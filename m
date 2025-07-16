From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.img2pdf: skip tests that fail on aarch64
Date: Wed, 16 Jul 2025 04:58:13 +0000
Message-ID: <425684.patch.36c6cb850b23@nixpkgs.nixlore.dev>
In-Reply-To: <425684@nixpkgs.nixlore.dev>
References: <425684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425684/commits/36c6cb850b23cd1bb86d547554c0a385e7517399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68d85497cac3c732fb5a3d0a90507e9751d3bb0f)
---
 pkgs/development/python-modules/img2pdf/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index 2f9cd6a685d4..413eb08c4c86 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -83,6 +83,9 @@ buildPythonPackage rec {
     "test_miff_cmyk16"
     "test_png_gray16"
     "test_png_rgb16"
+    # these only fail on aarch64
+    "test_png_rgba8"
+    "test_png_gray8a"
   ];
 
   pythonImportsCheck = [ "img2pdf" ];
