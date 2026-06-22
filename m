From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xmodem: modernize
Date: Mon, 22 Jun 2026 17:36:12 +0000
Message-ID: <534322.patch.a70772a6a4e3@nixpkgs.nixlore.dev>
In-Reply-To: <534322@nixpkgs.nixlore.dev>
References: <534322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534322/commits/a70772a6a4e3f5961c211fbfcdb2611d9e1916f0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmodem/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xmodem/default.nix b/pkgs/development/python-modules/xmodem/default.nix
index c10c76dac747..1a9115e52ae4 100644
--- a/pkgs/development/python-modules/xmodem/default.nix
+++ b/pkgs/development/python-modules/xmodem/default.nix
@@ -8,16 +8,18 @@
   lrzsz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xmodem";
   version = "0.4.7";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tehmaze";
     repo = "xmodem";
-    tag = version;
-    sha256 = "sha256-kwPA/lYiv6IJSKGRuH13tBofZwp19vebwQniHK7A/i8=";
+    tag = finalAttrs.version;
+    hash = "sha256-kwPA/lYiv6IJSKGRuH13tBofZwp19vebwQniHK7A/i8=";
   };
 
   build-system = [ setuptools ];
@@ -32,10 +34,12 @@ buildPythonPackage rec {
     pytest
   '';
 
+  pythonImportsCheck = [ "xmodem" ];
+
   meta = {
     description = "Pure python implementation of the XMODEM protocol";
     maintainers = with lib.maintainers; [ emantor ];
     homepage = "https://github.com/tehmaze/xmodem";
     license = lib.licenses.mit;
   };
-}
+})
