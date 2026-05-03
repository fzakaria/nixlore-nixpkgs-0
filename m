From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pysdl3: remove rec
Date: Sun, 03 May 2026 23:27:45 +0000
Message-ID: <516273.patch.545edd0fe67c@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273/commits/545edd0fe67c088b9b4dac489ceb37cba93f2ac1
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl3/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
index 25e3c848e5b0..c9803688f8ae 100644
--- a/pkgs/development/python-modules/pysdl3/default.nix
+++ b/pkgs/development/python-modules/pysdl3/default.nix
@@ -27,10 +27,11 @@ let
     else
       throw "PySDL3 does not support ${stdenv.hostPlatform.uname.system}";
   lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
+  version = "0.9.11b1";
 in
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "pysdl3";
-  version = "0.9.11b1";
+  inherit version;
   pyproject = true;
 
   pythonImportsCheck = [ "sdl3" ];
