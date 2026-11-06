From: "absintheg" <289622555+absintheg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-firewall-tool: add port closing option
Date: Fri, 06 Nov 2026 11:50:04 +0000
Message-ID: <583983.patch.e6a7a333e9a2@nixpkgs.nixlore.dev>
In-Reply-To: <583983@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983/commits/e6a7a333e9a2a528c0edc9454c40dfd62496062b
X-GitHub-Login: absintheg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-firewall-tool/nixos-firewall-tool   | 25 +++++++++++++++++++
 .../nixos-firewall-tool/nixos-firewall-tool.1 |  3 +++
 .../nixos-firewall-tool.bash                  |  4 +--
 .../nixos-firewall-tool.fish                  |  3 ++-
 4 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
index a9cb27881573..944a0d30b934 100755
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
@@ -32,6 +32,12 @@ Open UDP port:
 Show all firewall rules:
   nixos-firewall-tool show
 
+Close TCP port:
+  nixos-firewall-tool close tcp 8888
+
+Close UDP port:
+  nixos-firewall-tool close udp 51820
+
 Reset firewall configuration to system settings:
   nixos-firewall-tool reset"
 }
@@ -70,6 +76,24 @@ case $1 in
         ;;
     esac
   ;;
+  "close")
+    if [[ -z ${2+x} ]] || [[ -z ${3+x} ]]; then
+      show_help
+      exit 1
+    fi
+
+    protocol="$2"
+    port="$3"
+
+    case $BACKEND in
+      iptables)
+        ip46tables -D nixos-fw -p "$protocol" --dport "$port" -j nixos-fw-accept
+        ;;
+      nftables)
+        nft delete element inet nixos-fw "temp-ports" "{ $protocol . $port }"
+        ;;
+    esac
+  ;;
   "reset")
     case $BACKEND in
       iptables)
@@ -89,3 +113,4 @@ case $1 in
     exit 1
   ;;
 esac
+
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1 b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1
index 600c3f1e58ea..873ab0c93e9c 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.1
@@ -13,5 +13,8 @@ Open UDP port:
 Show all firewall rules:
   nixos-firewall-tool show
 
+Close a temporarily opened port:
+  nixos-firewall-tool close tcp 8888
+
 Reset firewall configuration to system settings:
   nixos-firewall-tool reset
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.bash b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.bash
index 440ffeac9cf9..53836e6a28e8 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.bash
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.bash
@@ -1,11 +1,11 @@
 _nixos_firewall_tool() {
   case "${COMP_CWORD}" in
     1)
-      COMPREPLY=($(compgen -W "open show reset" -- "${COMP_WORDS[1]}"))
+      COMPREPLY=($(compgen -W "open close show reset" -- "${COMP_WORDS[1]}"))
       ;;
     2)
       case "${COMP_WORDS[1]}" in
-        "open")
+        "open"|"close")
           COMPREPLY=($(compgen -W "tcp udp" -- "${COMP_WORDS[2]}"))
           ;;
         *)
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.fish b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.fish
index 0cd8a61b13c8..26ee1b200c13 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.fish
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.fish
@@ -2,4 +2,5 @@ complete -c nixos-firewall-tool -f
 complete -c nixos-firewall-tool -k -a reset -d 'Reset firewall configuration to system settings' -n "__fish_is_first_token"
 complete -c nixos-firewall-tool -k -a show -d 'Show all firewall rules' -n "__fish_is_first_token"
 complete -c nixos-firewall-tool -k -a open -d 'Open a port temporarily' -n "__fish_is_first_token"
-complete -c nixos-firewall-tool -k -a "tcp udp" -n "__fish_seen_subcommand_from open && __fish_is_nth_token 2"
+complete -c nixos-firewall-tool -k -a close -d 'Close a temporarily opened port' -n "__fish_is_first_token"
+complete -c nixos-firewall-tool -k -a "tcp udp" -n "__fish_seen_subcommand_from open close && __fish_is_nth_token 2"
