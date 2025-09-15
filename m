From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxmltools: fix by removing outdated patch
Date: Mon, 15 Sep 2025 21:46:41 +0000
Message-ID: <443272.patch.37552f074ac3@nixpkgs.nixlore.dev>
In-Reply-To: <443272@nixpkgs.nixlore.dev>
References: <443272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443272/commits/37552f074ac3404632abc8eb9ce8c02825e76742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxmltools/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/onnxmltools/default.nix b/pkgs/development/python-modules/onnxmltools/default.nix
index 809ab48115ba..97989b997c5d 100644
--- a/pkgs/development/python-modules/onnxmltools/default.nix
+++ b/pkgs/development/python-modules/onnxmltools/default.nix
@@ -33,13 +33,6 @@ buildPythonPackage rec {
     hash = "sha256-CcZlGLX8/ANHnhoOv5s/ybBN74gRH/8eLYJ6q/BJo/4=";
   };
 
-  postPatch = ''
-    substituteInPlace onnxmltools/proto/__init__.py \
-      --replace-fail \
-        "from onnx.helper import split_complex_to_pairs" \
-        "from onnx.helper import _split_complex_to_pairs as split_complex_to_pairs"
-  '';
-
   build-system = [
     setuptools
   ];
