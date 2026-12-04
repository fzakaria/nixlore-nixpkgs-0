From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ell: add pkgConfigModules/testMetaPkgConfig, use tag
Date: Fri, 04 Dec 2026 14:31:11 +0000
Message-ID: <597516.patch.28a58e01b4a0@nixpkgs.nixlore.dev>
In-Reply-To: <597516@nixpkgs.nixlore.dev>
References: <597516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597516/commits/28a58e01b4a009c54b20bb2a561dca7a0aeda8bf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/ell/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/ell/package.nix b/pkgs/by-name/el/ell/package.nix
index 61bcc69a5ba4..6975b1dbad9a 100644
--- a/pkgs/by-name/el/ell/package.nix
+++ b/pkgs/by-name/el/ell/package.nix
@@ -7,6 +7,7 @@
   dbus,
   sysctl,
   gitUpdater,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/libs/ell/ell.git";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-RhT36DWIdEpe6WmA7spBt/0peBj4cpy1Qe64/SRBmPs=";
   };
 
@@ -55,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = gitUpdater {
       url = "https://git.kernel.org/pub/scm/libs/ell/ell.git";
     };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -71,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       mic92
     ];
+    pkgConfigModules = [ "ell" ];
   };
 })
