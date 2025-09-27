From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iptables-insert-before: init at 0.0.1
Date: Sat, 27 Sep 2025 00:02:45 +0000
Message-ID: <446484.patch.be3eb49b120c@nixpkgs.nixlore.dev>
In-Reply-To: <446484@nixpkgs.nixlore.dev>
References: <446484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446484/commits/be3eb49b120c9d15b715274ca2b1a5e27d68c62e
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yoinked, adapted, and updated from;
https://github.com/network-utilities/iptables-insert-before-logging

Because certain applications, Docker, have rules that consume more
packets than it really should, ex;

```bash
iptables -t nat -A PREROUTING -m addrtype --dst-type LOCAL -j DOCKER
```

Plus it is useful to have the option to inject rules prior to;

```bash
iptables -A nixos-fw -j nixos-fw-log-refuse
```
---
 .../iptables-insert-before.sh                 | 112 ++++++++++++++++++
 .../ip/iptables-insert-before/package.nix     |  28 +++++
 2 files changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/ip/iptables-insert-before/iptables-insert-before.sh
 create mode 100644 pkgs/by-name/ip/iptables-insert-before/package.nix

diff --git a/pkgs/by-name/ip/iptables-insert-before/iptables-insert-before.sh b/pkgs/by-name/ip/iptables-insert-before/iptables-insert-before.sh
new file mode 100644
index 000000000000..c5d87e6d853b
--- /dev/null
+++ b/pkgs/by-name/ip/iptables-insert-before/iptables-insert-before.sh
@@ -0,0 +1,112 @@
+#!/usr/bin/env bash
+# set -uTEe -o pipefail;
+
+__usage__() {
+  local _message="${1}";
+
+  cat <<EOF
+Insert iptables rule before given target or append rule if target is not found
+
+-h,   --help
+  Print this message and exit
+
+-t,  --target "<REGEXP>"
+  Pattern to match against 'iptables -S' or 'iptables -t nat' output to insert rules before
+
+--
+  Must be declared as final option, all remaining words will be passed to iptables with minimal modification
+
+Example, supose Tor is listening on address '192.168.4.2' on various ports for
+client from '192.168.4.19' but Docker is gobbling all local address packets,
+this script may be used for injecting a jump to a custom chain before Docker;
+
+  iptables -t nat -N tor-middle-box
+  iptables -t nat -A tor-middle-box -p udp --dport 53 -j DNAT --to-destination 192.168.4.2:9053
+  iptables -t nat -A tor-middle-box -p udp --dport 5353 -j DNAT --to-destination 192.168.4.2:9053
+  iptables -t nat -A tor-middle-box -p tcp --dport 9050 -j DNAT --to-destination 192.168.4.2:9050
+  iptables -t nat -A tor-middle-box -p tcp ! --dport 9040 --syn -j DNAT --to-destination 192.168.4.2:9040
+
+  ./iptables-insert-before.sh --target '-j DOCKER$' -- -t nat -A PREROUTING -s 192.168.4.19 -j tor-middle-box
+EOF
+
+  if (( ${#_message} )); then
+    printf '\n';
+    printf >&2 '%s\n' "${_message}";
+  fi
+}
+
+while (( ${#@} )); do
+  case "${1}" in
+    -t|--target)
+      _target="${2}";
+      shift 2;
+    ;;
+    --)
+      shift 1;
+      _rules=( "${@}" );
+      shift "${#@}";
+    ;;
+    -h|--help)
+      __usage__ '';
+      exit 0;
+    ;;
+    *)
+      __usage__ "Error: unrecognized argument(s): ${*}";
+      exit 1;
+    ;;
+  esac
+done
+
+if ! (( ${#_target} )); then
+  __usage__ 'Error: missing required value for --target';
+  exit 1;
+elif ! (( ${#_rules[@]} )); then
+  __usage__ 'Error: missing required values after --';
+  exit 1;
+fi
+
+case "${_rules[*]}" in
+  '-t '*|'--table '*)
+    _table=( "${_rules[@]:0:2}" );
+    _chain_name="${_rules[3]}";
+  ;;
+  *)
+    _chain_name="${_rules[1]}";
+  ;;
+esac
+
+_insert_rulenum="$(
+  iptables "${_table[@]}" -S "${_chain_name:?Undefined chain name}" |
+    awk -v _target="${_target}" '{
+      if ($0 ~ _target) {
+        _line_number = NR;
+        nextfile;
+      }
+  }
+  END {
+    if (_line_number) {
+      print _line_number - 1;
+    } else {
+      print NR;
+    }
+  }'
+)";
+
+case "${_rules[*]}" in
+  '-t '*|'--table '*)
+    _args_check=( "${_rules[@]:0:2}" '-C' "${_rules[@]:3}" );
+    _args_delete=( "${_rules[@]:0:2}" '-D' "${_rules[@]:3}" );
+    _args_insert=( "${_rules[@]:0:2}" '-I' "${_chain_name}" "${_insert_rulenum}" "${_rules[@]:4}" );
+  ;;
+  *)
+    _args_check=( '-C' "${_rules[@]:1}" );
+    _args_delete=( '-D' "${_rules[@]:1}" );
+    _args_insert=( '-I' "${_chain_name}" "${_insert_rulenum}" "${_rules[@]:2}" );
+  ;;
+esac
+
+if iptables "${_args_check[@]}" 1>/dev/null 2>&1; then
+  iptables "${_args_delete[@]}";
+fi
+iptables "${_args_insert[@]}";
+
diff --git a/pkgs/by-name/ip/iptables-insert-before/package.nix b/pkgs/by-name/ip/iptables-insert-before/package.nix
new file mode 100644
index 000000000000..a87c1fdfa56d
--- /dev/null
+++ b/pkgs/by-name/ip/iptables-insert-before/package.nix
@@ -0,0 +1,28 @@
+{
+  writeShellApplication,
+  lib,
+  gawk,
+}:
+writeShellApplication {
+  name = "iptables-insert-before";
+  text = builtins.readFile ./iptables-insert-before.sh;
+  runtimeInputs = [ gawk ];
+  bashOptions = [
+    "errexit"
+    "nounset"
+    "pipefail"
+    "errtrace"
+    "functrace"
+  ];
+  derivationArgs = {
+    version = "0.0.1";
+  };
+  meta = with lib; {
+    homepage = "https://github.com/network-utilities";
+    description = "Insert iptables rules before a target";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ S0AndS0 ];
+    platforms = platforms.linux;
+    # mainProgram = "bin/iptables-insert-before.sh";
+  };
+}
