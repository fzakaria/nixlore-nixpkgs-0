From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] python3Packages.cflib: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 14:02:46 +0000
Message-ID: <564599.patch.937d6d8e8256@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/937d6d8e825606842ea64c758c5556d8a6637811
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cflib/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
index 898dca90e8c4..fe301e32afe0 100644
--- a/pkgs/development/python-modules/cflib/default.nix
+++ b/pkgs/development/python-modules/cflib/default.nix
@@ -14,7 +14,7 @@
   udevCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cflib";
   version = "0.1.31";
   pyproject = true;
@@ -22,12 +22,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bitcraze";
     repo = "crazyflie-lib-python";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-PYAkN52dx1qeRKoe5FwpKj1A4oJNYb7Dx8vko9Pwspw=";
   };
 
-  strictDeps = true;
-
   build-system = [
     setuptools
     setuptools-scm
@@ -84,9 +82,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for the Crazyflie quadcopter by Bitcraze";
     homepage = "https://github.com/bitcraze/crazyflie-lib-python";
-    changelog = "https://github.com/bitcraze/crazyflie-lib-python/releases/tag/${src.tag}";
+    changelog = "https://github.com/bitcraze/crazyflie-lib-python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.brianmcgillion ];
     platforms = lib.platforms.linux;
   };
-}
+})
