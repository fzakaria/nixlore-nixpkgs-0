From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] universal-android-debloater: add missing dbus dependency
Date: Sun, 08 Feb 2026 06:24:24 +0000
Message-ID: <488224.patch.2b672cc23b59@nixpkgs.nixlore.dev>
In-Reply-To: <488224@nixpkgs.nixlore.dev>
References: <488224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488224/commits/2b672cc23b59c9925e452eabe5821a31b1a039c5
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/universal-android-debloater/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
index 2f026020ad68..1fadf2cd4bba 100644
--- a/pkgs/by-name/un/universal-android-debloater/package.nix
+++ b/pkgs/by-name/un/universal-android-debloater/package.nix
@@ -1,6 +1,7 @@
 {
   android-tools,
   clang,
+  dbus,
   expat,
   fetchFromGitHub,
   fontconfig,
@@ -56,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/uad-ng --prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath (
         [
+          dbus
           fontconfig
           freetype
           libglvnd
