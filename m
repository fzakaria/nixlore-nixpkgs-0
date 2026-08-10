From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.dscribe: fix version metadata mismatch
Date: Mon, 10 Aug 2026 14:11:54 +0000
Message-ID: <551156.patch.6d93a8d764e5@nixpkgs.nixlore.dev>
In-Reply-To: <551156@nixpkgs.nixlore.dev>
References: <551156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551156/commits/6d93a8d764e5312ed96168bee088e6fbad8e4fae
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dscribe/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dscribe/default.nix b/pkgs/development/python-modules/dscribe/default.nix
index 7658089a33a0..9986de747d77 100644
--- a/pkgs/development/python-modules/dscribe/default.nix
+++ b/pkgs/development/python-modules/dscribe/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  pyprojectVersionPatchHook,
 
   # build-system
   pybind11,
@@ -44,6 +45,10 @@ buildPythonPackage rec {
     })
   ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     pybind11
     setuptools
