From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos-version: add --kernel-version and --specialisations
Date: Sat, 26 Sep 2026 20:40:43 +0000
Message-ID: <567238.patch.6025007e0e22@nixpkgs.nixlore.dev>
In-Reply-To: <567238@nixpkgs.nixlore.dev>
References: <567238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567238/commits/6025007e0e2267beda27e5d52d598c79162fd5e7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-version.sh | 15 +++++++++++++++
 nixos/modules/installer/tools/tools.nix        | 10 +++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index 39e34a3718cb..c9ca4a634d82 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -20,6 +20,21 @@ case "$1" in
     fi
     echo "@configurationRevision@"
     ;;
+  --kernel-version)
+    if [[ "@kernelVersion@" =~ "@" ]]; then
+      echo "$0: kernel version is unknown" >&2
+      exit 1
+    fi
+    echo "@kernelVersion@"
+    ;;
+  --specialisations)
+    if [[ -z "@specialisations@" ]]; then
+      echo "$0: no specialisations found" >&2
+      exit 1
+    else
+      echo "@specialisations@"
+    fi
+    ;;
   --json)
     cat <<EOF
 @json@
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 38feb4165cf4..7757a8b4e836 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -53,13 +53,21 @@ let
   nixos-version = makeProg {
     name = "nixos-version";
     src = ./nixos-version.sh;
-    replacements = {
+    replacements = rec {
       inherit (pkgs) runtimeShell;
       inherit (config.system.nixos) version codeName revision;
       inherit (config.system) configurationRevision;
+      kernelVersion =
+        if config.boot.kernel.enable then config.boot.kernelPackages.kernel.version else null;
+      specialisations = lib.attrNames config.specialisation;
+
       json = builtins.toJSON (
         {
           nixosVersion = config.system.nixos.version;
+          inherit kernelVersion specialisations;
+        }
+        // lib.optionalAttrs (kernelVersion != null) {
+          inherit kernelVersion;
         }
         // lib.optionalAttrs (config.system.nixos.revision != null) {
           nixpkgsRevision = config.system.nixos.revision;
