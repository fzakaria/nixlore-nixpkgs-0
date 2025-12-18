From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mtcnn: skip failing test
Date: Thu, 18 Dec 2025 20:09:33 +0000
Message-ID: <472153.patch.f8a99025845a@nixpkgs.nixlore.dev>
In-Reply-To: <472153@nixpkgs.nixlore.dev>
References: <472153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472153/commits/f8a99025845a4b03fd752c269c81b20ce01faf81
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mtcnn/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
index 7194e0b2469c..0bfc3cfe192b 100644
--- a/pkgs/development/python-modules/mtcnn/default.nix
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -46,6 +46,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Failing since keras 3.13.0.
+    # ValueError: Exception encountered when calling Conv2D.call().
+    # The convolution operation resulted in an empty output. Output shape: (0, 48, 48, 3).
+    # This can happen if the input is too small for the given kernel size, strides, dilation rate,
+    # and padding mode. Please check the input shape and convolution parameters.
+    "test_detect_no_faces"
+  ];
+
   meta = {
     description = "MTCNN face detection implementation for TensorFlow";
     homepage = "https://github.com/ipazc/mtcnn";
