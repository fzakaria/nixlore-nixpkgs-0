From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.tokenspeed-mla: 0.1.5 -> 0.2.10
Date: Tue, 15 Sep 2026 08:30:32 +0000
Message-ID: <563508.patch.4de87030df8d@nixpkgs.nixlore.dev>
In-Reply-To: <563508@nixpkgs.nixlore.dev>
References: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508/commits/4de87030df8d3e618be3115de766d91087c79d35
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lightseekorg/tokenspeed/compare/a39b3854dfd9b08a410028dbe5260eda08ef6b63...bf2e923bb422bbc3777fec11ad6b388d2576fde1
---
 .../python-modules/tokenspeed-mla/default.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tokenspeed-mla/default.nix b/pkgs/development/python-modules/tokenspeed-mla/default.nix
index 4813cd099604..d22127a0da2d 100644
--- a/pkgs/development/python-modules/tokenspeed-mla/default.nix
+++ b/pkgs/development/python-modules/tokenspeed-mla/default.nix
@@ -14,15 +14,16 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "tokenspeed-mla";
-  version = "0.1.5";
+  version = "0.2.10";
   pyproject = true;
   __structuredAttrs = true;
 
+  # No git tags. Using the commits named 'Update tokenspeed-mla to XXX'
   src = fetchFromGitHub {
     owner = "lightseekorg";
     repo = "tokenspeed";
-    rev = "a39b3854dfd9b08a410028dbe5260eda08ef6b63";
-    hash = "sha256-rl+cpZabmK24nMcam5Ud4GqnpLA3TqpVRznlX6lz6Xs=";
+    rev = "bf2e923bb422bbc3777fec11ad6b388d2576fde1";
+    hash = "sha256-UmcM+lALQoTbbbbp4D3woo5vsNICbY9m/MS3wjdyJeE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/tokenspeed-mla";
@@ -31,6 +32,9 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "apache-tvm-ffi"
+  ];
   dependencies = [
     apache-tvm-ffi
     nvidia-cutlass-dsl
