From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dscribe: fix numpy compatibility
Date: Mon, 23 Mar 2026 10:33:47 +0000
Message-ID: <502507.patch.d529fde2ab40@nixpkgs.nixlore.dev>
In-Reply-To: <502507@nixpkgs.nixlore.dev>
References: <502507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502507/commits/d529fde2ab40672a6ebacd2fd564fe5989544a25
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dscribe/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/dscribe/default.nix b/pkgs/development/python-modules/dscribe/default.nix
index 28598f530629..7658089a33a0 100644
--- a/pkgs/development/python-modules/dscribe/default.nix
+++ b/pkgs/development/python-modules/dscribe/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   pybind11,
@@ -34,6 +35,15 @@ buildPythonPackage rec {
     hash = "sha256-2JY24cR2ie4+4svVWC4rm3Iy6Wfg0n2vkINz032kPWc=";
   };
 
+  patches = [
+    # Fixes numpy compatibility
+    (fetchpatch {
+      name = "dscribe-numpy-compatibility";
+      url = "https://github.com/SINGROUP/dscribe/pull/162.patch";
+      hash = "sha256-mSKIerAIqdRp6b/ylqcYr8VwLCGxw5fz/5foo0ZQqgk=";
+    })
+  ];
+
   build-system = [
     pybind11
     setuptools
