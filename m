From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.aiosendspin: migrate to finalAttrs
Date: Mon, 13 Apr 2026 00:27:03 +0000
Message-ID: <509421.patch.5ed4058a864c@nixpkgs.nixlore.dev>
In-Reply-To: <509421@nixpkgs.nixlore.dev>
References: <509421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509421/commits/5ed4058a864c7b61ec50940ef5b69f40824eef6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aiosendspin/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index c7cf72fbf1fd..61d956a7c0a7 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -28,7 +28,7 @@
   nixosTests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
   version = "4.4.0";
   pyproject = true;
@@ -36,14 +36,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-7edFCGNbECW5rrTbF7vJ4lJUc2IrQZD9VTR3IxJRP08=";
   };
 
   # https://github.com/Sendspin/aiosendspin/blob/4.4.0/pyproject.toml#L7
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
   '';
 
   build-system = [
@@ -79,10 +79,10 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/Sendspin/aiosendspin/releases/tag/${src.tag}";
+    changelog = "https://github.com/Sendspin/aiosendspin/releases/tag/${finalAttrs.src.tag}";
     description = "Async Python library implementing the Sendspin Protocol";
     homepage = "https://github.com/Sendspin/aiosendspin";
     license = lib.licenses.asl20;
     inherit (music-assistant.meta) maintainers;
   };
-}
+})
