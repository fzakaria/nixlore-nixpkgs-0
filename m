From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onnxslim: use finalAttrs
Date: Sun, 08 Mar 2026 22:27:31 +0000
Message-ID: <498053.patch.0890fdf0ee29@nixpkgs.nixlore.dev>
In-Reply-To: <498053@nixpkgs.nixlore.dev>
References: <498053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498053/commits/0890fdf0ee29e365aaf769fa4d6a419bba9835b7
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxslim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
index 3341a0cb317b..89ec78ae33b2 100644
--- a/pkgs/development/python-modules/onnxslim/default.nix
+++ b/pkgs/development/python-modules/onnxslim/default.nix
@@ -13,7 +13,7 @@
   sympy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "onnxslim";
   version = "0.1.82";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "inisis";
     repo = "OnnxSlim";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-hrrCodLaHVo/YRq0HczxogcZQSwZKxZthyLYxz/+XJ0=";
   };
 
@@ -46,4 +46,4 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/onnxslim/";
     license = lib.licenses.mit;
   };
-}
+})
