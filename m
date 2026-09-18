From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.nanoeigenpy: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 14:02:58 +0000
Message-ID: <564599.patch.36400d56d9dc@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/36400d56d9dc064723fb71661ba33d68ad29733d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nanoeigenpy/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nanoeigenpy/default.nix b/pkgs/development/python-modules/nanoeigenpy/default.nix
index cb0bc0f29bc3..3c521499d5f5 100644
--- a/pkgs/development/python-modules/nanoeigenpy/default.nix
+++ b/pkgs/development/python-modules/nanoeigenpy/default.nix
@@ -21,7 +21,7 @@
   scipy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nanoeigenpy";
   version = "0.5.0";
   pyproject = false; # Built with cmake
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Simple-Robotics";
     repo = "nanoeigenpy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-FWNIZFzY7BXC3vQKsIUFIJr3dQ8V1+OOmt5mKQP9/3M=";
   };
 
@@ -58,8 +58,6 @@ buildPythonPackage rec {
     # (lib.cmakeBool "BUILD_WITH_ACCELERATE_SUPPORT" stdenv.hostPlatform.isDarwin)
   ];
 
-  strictDeps = true;
-
   buildInputs = [ jrl-cmakemodules ];
   nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [ nanobind ];
   propagatedBuildInputs = [
@@ -91,9 +89,9 @@ buildPythonPackage rec {
   meta = {
     description = "Support library for bindings between Eigen in C++ and Python, based on nanobind";
     homepage = "https://github.com/Simple-Robotics/nanoeigenpy";
-    changelog = "https://github.com/Simple-Robotics/nanoeigenpy/releases/tag/${src.tag}";
+    changelog = "https://github.com/Simple-Robotics/nanoeigenpy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nim65s ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
-}
+})
