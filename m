From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] keybase-gui: migrate to finalAttrs and structured attrs
Date: Sat, 13 Jun 2026 14:34:25 +0000
Message-ID: <531385.patch.63a168cf68d4@nixpkgs.nixlore.dev>
In-Reply-To: <531385@nixpkgs.nixlore.dev>
References: <531385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531385/commits/63a168cf68d436f7fd7a15bc31e7d9e09a78c97e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the keybase-gui derivation to follow current Nixpkgs
conventions:

- Replace `rec` with a `finalAttrs: { ... }` lambda.
- Use `finalAttrs.version` when constructing the .deb URL.
- Enable `strictDeps` and `__structuredAttrs` for cleaner dependency
  boundaries and improved evaluation consistency.
- No functional changes to the resulting keybase-gui package; this is a
  structural modernization consistent with the refactor applied to
  keybase itself.
---
 pkgs/tools/security/keybase/gui.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index dc3ae3bec622..9437a3315bed 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -44,15 +44,20 @@ let
   versionSuffix = "20250428154451.19f9cfeddb";
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "keybase-gui";
   version = "6.5.1"; # Find latest version and versionSuffix from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
 
   src = fetchurl {
-    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
+    url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${
+      finalAttrs.version + "-" + versionSuffix
+    }_amd64.deb";
     hash = "sha256-PCKi1lavGwLbCoMTMG4h6PJTIzwRAu542eYqDDKzU4Y=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoPatchelfHook
     wrapGAppsHook3
@@ -159,4 +164,4 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
   };
-}
+})
