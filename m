From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] cygwin-dll-link: use link for cygwin1.dll
Date: Tue, 30 Sep 2025 16:24:10 +0000
Message-ID: <447520.patch.8994cb1f8dac@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/8994cb1f8dac3c1b7ae8b803d33b2cd10a0947dd
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/cygwin-dll-link.sh | 6 +++++-
 pkgs/stdenv/generic/make-derivation.nix           | 1 -
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
index 575e06f9e164..2daf6cd8dd39 100644
--- a/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/cygwin-dll-link.sh
@@ -27,7 +27,11 @@ _linkDeps() {
   local dll
   _dllDeps "$target" | while read dll; do
     echo '  dll:' "$dll"
-    if [[ -e "$dir/$dll" ]]; then continue; fi
+    if [[ -L "$dir/$dll" || -e "$dir/$dll" ]]; then continue; fi
+    if [[ $dll = cygwin1.dll ]]; then
+      CYGWIN+=\ winsymlinks:nativestrict ln -sr /bin/cygwin1.dll "$dir"
+      continue
+    fi
     # Locate the DLL - it should be an *executable* file on $LINK_DLL_FOLDERS.
     local dllPath="$(PATH="$(dirname "$target"):$LINK_DLL_FOLDERS" type -P "$dll")"
     if [[ -z "$dllPath" ]]; then
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index cdfeb34a2411..0a46f9b11c53 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -705,7 +705,6 @@ let
               allowedImpureDLLs
               ++ lib.optionals isCygwin [
                 "KERNEL32.dll"
-                "cygwin1.dll"
               ];
           }
           // (
