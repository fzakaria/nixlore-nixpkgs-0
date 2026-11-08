From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vegafusion: use system Rust libraries
Date: Sun, 08 Nov 2026 17:51:43 +0000
Message-ID: <585024.patch.53bb6da68811@nixpkgs.nixlore.dev>
In-Reply-To: <585024@nixpkgs.nixlore.dev>
References: <585024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585024/commits/53bb6da688119388af4606cf6b0e05de3487dd16
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vegafusion/default.nix      | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
index 1feb046ad299..55b9198b3a17 100644
--- a/pkgs/development/python-modules/vegafusion/default.nix
+++ b/pkgs/development/python-modules/vegafusion/default.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   rustPlatform,
   pytestCheckHook,
+  # system libs
+  pkg-config,
+  pkgsHostTarget,
   # Deps
   arro3-core,
   protobuf,
@@ -49,13 +52,18 @@ buildPythonPackage rec {
 
   buildAndTestSubdir = "vegafusion-python";
 
-  buildInputs = [ protobuf ];
-
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
+  buildInputs = [
+    protobuf
+    pkgsHostTarget.zstd
   ];
 
+  nativeBuildInputs =
+    (with rustPlatform; [
+      cargoSetupHook
+      maturinBuildHook
+    ])
+    ++ [ pkg-config ];
+
   dependencies = [
     arro3-core
     psutil
