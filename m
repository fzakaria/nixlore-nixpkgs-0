From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: add system.nix and nixos-system support
Date: Fri, 24 Jul 2026 12:44:39 +0000
Message-ID: <545228.patch.9e98a77ba1e1@nixpkgs.nixlore.dev>
In-Reply-To: <545228@nixpkgs.nixlore.dev>
References: <545228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545228/commits/9e98a77ba1e1a067707d281a82fa92f0c838ee27
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Detect `<nixos-system>` in NIX_PATH and /etc/nixos/system.nix before
falling back to nixos-config or flake auto-detect. For system.nix and
nixos-system paths, select the hostname attribute similar to flake.

This allows nixos-option to work with self-contained system
configurations, matching what nixos-rebuild-ng already supports.
---
 pkgs/by-name/ni/nixos-option/nixos-option.8  |  4 ++++
 pkgs/by-name/ni/nixos-option/nixos-option.sh | 25 +++++++++++++-------
 2 files changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.8 b/pkgs/by-name/ni/nixos-option/nixos-option.8
index 58d51c6a4c75..5e011f286ed7 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.8
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.8
@@ -29,6 +29,10 @@ in
 (which by default is
 .Pa /etc/nixos/configuration.nix Ns
 ),
+.Pa nixos-system
+in
+.Ev NIX_PATH ,
+.Pa /etc/nixos/system.nix ,
 .Pa /etc/nixos/flake.nix
 or the file and attribute specified by the
 .Fl I
diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
index d5d9b5b29f45..2dc6091ffdd9 100644
--- a/pkgs/by-name/ni/nixos-option/nixos-option.sh
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.sh
@@ -5,7 +5,7 @@ set -eou pipefail
 recursive=false
 no_flake=false
 positional_args=()
-nix_args=(--arg nixos "import <nixpkgs/nixos> { }")
+nix_args=()
 flake=""
 
 
@@ -83,18 +83,31 @@ done
 
 # Detection order, from high to low:
 # `--flake`
+# <nixos-system> in NIX_PATH
+# /etc/nixos/system.nix
 # $NIXOS_CONFIG
 # nixos-config=<path> in NIX_PATH (normally /etc/nixos/configuration.nix)
 # `-I` (implies `--no-flake`)
 # `--no-flake`
 # /etc/nixos/flake.nix (if exists)
 
-if [[ -n "${NIXOS_CONFIG:-}" ]] || nix-instantiate --find-file nixos-config >/dev/null 2>&1; then
-  no_flake=true
+hostname=$(< /proc/sys/kernel/hostname)
+if [[ -z "${hostname:-}" ]]; then
+  hostname=default
 fi
 
-if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "false" ]]; then
+if [[ -n "$flake" ]]; then
+  : # flake set by --flake flag, handled below
+elif nix-instantiate --find-file nixos-system >/dev/null 2>&1; then
+  nix_args+=(--arg nixos "(import <nixos-system>).\"$hostname\"")
+elif [[ -e /etc/nixos/system.nix ]]; then
+  nix_args+=(--arg nixos "(import /etc/nixos/system.nix).\"$hostname\"")
+elif [[ -n "${NIXOS_CONFIG:-}" ]] || nix-instantiate --find-file nixos-config >/dev/null 2>&1; then
+  nix_args+=(--arg nixos "import <nixpkgs/nixos> { }")
+elif [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "false" ]]; then
   flake="$(dirname "$(realpath /etc/nixos/flake.nix)")"
+else
+  nix_args+=(--arg nixos "import <nixpkgs/nixos> { }")
 fi
 
 if [[ -n "$flake" ]]; then
@@ -111,10 +124,6 @@ if [[ -n "$flake" ]]; then
     fi
   fi
   if [[ -z "${flakeAttr:-}" ]]; then
-    hostname=$(< /proc/sys/kernel/hostname)
-    if [[ -z "${hostname:-}" ]]; then
-      hostname=default
-    fi
     flakeAttr="nixosConfigurations.\"$hostname\""
   else
     flakeAttr="nixosConfigurations.\"$flakeAttr\""
