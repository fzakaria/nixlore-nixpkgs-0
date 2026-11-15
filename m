From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.treescope: 0.1.10 -> 0.1.11
Date: Sun, 15 Nov 2026 07:32:06 +0000
Message-ID: <588501.patch.3785d2936a75@nixpkgs.nixlore.dev>
In-Reply-To: <588501@nixpkgs.nixlore.dev>
References: <588501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588501/commits/3785d2936a75d9be249c78e3b5405fc6b2d69b25
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/treescope/compare/v0.1.10...v0.1.11

Changelog: https://github.com/google-deepmind/treescope/releases/tag/v0.1.11
---
 .../python-modules/treescope/default.nix          | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
index 8ca7b4b15bf7..72868cb1408f 100644
--- a/pkgs/development/python-modules/treescope/default.nix
+++ b/pkgs/development/python-modules/treescope/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   flit-core,
@@ -26,26 +25,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "treescope";
-  version = "0.1.10";
+  version = "0.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
     repo = "treescope";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SfycwuI/B7S/rKkaqxtnJI26q89313pvj/Xsomg6qyA=";
+    hash = "sha256-tFv/hb+xgur/ntrJxDY2cZy8mwy9p9vhAwTlkUAQFu4=";
   };
 
-  patches = [
-    # Handle PyTorch versions without named tensor support (removed in torch 2.13):
-    # https://github.com/google-deepmind/treescope/pull/72
-    (fetchpatch {
-      name = "torch-without-named-tensors.patch";
-      url = "https://github.com/google-deepmind/treescope/commit/20a94822d0c4c0a55c10eaa8fed96a77757f4068.patch";
-      hash = "sha256-amv4AG2G7TXnzGYBE14mARQh8IYuH3RswtbywTmi4b4=";
-    })
-  ];
-
   build-system = [ flit-core ];
 
   dependencies = [ numpy ];
