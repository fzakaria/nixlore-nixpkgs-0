From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] cygwin-dll-link: use link for cygwin1.dll
Date: Fri, 02 Jan 2026 17:03:21 +0000
Message-ID: <476301.patch.c345cee8a133@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301/commits/c345cee8a133e44e881225f57ad3d8eecdcb9644
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh          | 6 +++++-
 pkgs/stdenv/generic/make-derivation.nix                     | 1 -
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
index 371ba633edc8..2d2023d49a71 100644
--- a/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
+++ b/pkgs/os-specific/cygwin/cygwin-dll-link-hook/cygwin-dll-link.sh
@@ -29,7 +29,11 @@ _linkDeps() {
   local dll
   _dllDeps "$target" | while read -r dll; do
     echo '  dll:' "$dll"
-    if [[ -e "$dir/$dll" ]]; then continue; fi
+    if [[ -L "$dir/$dll" || -e "$dir/$dll" ]]; then continue; fi
+    if [[ $dll = cygwin1.dll ]]; then
+      CYGWIN+=\ winsymlinks:nativestrict ln -sr /bin/cygwin1.dll "$dir"
+      continue
+    fi
     # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
     local dllPath
     if ! dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"; then
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index d66fbf71035e..4f5ee160dbcf 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -704,7 +704,6 @@ let
               allowedImpureDLLs
               ++ lib.optionals isCygwin [
                 "KERNEL32.dll"
-                "cygwin1.dll"
               ];
           }
           // (
