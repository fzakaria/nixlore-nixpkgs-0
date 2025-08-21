From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.cypari: add patch for aarch64
Date: Thu, 21 Aug 2025 00:51:07 +0000
Message-ID: <435440.patch.182971f37403@nixpkgs.nixlore.dev>
In-Reply-To: <435440@nixpkgs.nixlore.dev>
References: <435440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435440/commits/182971f37403397efe66f9e88656c3903b4777a2
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cypari/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
index 0e0b528ccad0..987a2438dfb0 100644
--- a/pkgs/development/python-modules/cypari/default.nix
+++ b/pkgs/development/python-modules/cypari/default.nix
@@ -3,6 +3,7 @@
   python,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   cython,
   gmp,
@@ -27,6 +28,13 @@ buildPythonPackage rec {
     substituteInPlace ./cypari/handle_error.pyx \
       --replace-fail "not a function in function call" "not a function in function cal"
   '';
+  patches = [
+    (fetchpatch {
+      name = "support-aarch64-linux.patch";
+      url = "https://github.com/3-manifolds/CyPari/commit/6197171b52ee4f44a4954ddd0e2e36769b189dee.patch";
+      hash = "sha256-j2P7DEGD2B8q9Hh4G2mQng76fQdUpeAdFYoTD7Ui/Dk=";
+    })
+  ];
 
   preBuild = ''
     mkdir libcache
