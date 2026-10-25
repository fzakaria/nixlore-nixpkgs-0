From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arro3-io: fix system libs
Date: Sun, 25 Oct 2026 15:05:47 +0000
Message-ID: <578849.patch.5155db6e8209@nixpkgs.nixlore.dev>
In-Reply-To: <578849@nixpkgs.nixlore.dev>
References: <578849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578849/commits/5155db6e8209f6a93863f112696c5dbbfa7d2418
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/python-modules/arro3/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/arro3/default.nix b/pkgs/development/python-modules/arro3/default.nix
index 23c510335174..15059fe3a850 100644
--- a/pkgs/development/python-modules/arro3/default.nix
+++ b/pkgs/development/python-modules/arro3/default.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  pkgs,
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
   pytestCheckHook,
   geoarrow-types,
   pyarrow,
@@ -57,8 +59,11 @@ let
       nativeBuildInputs = with rustPlatform; [
         cargoSetupHook
         maturinBuildHook
+        pkg-config
       ];
 
+      buildInputs = [ pkgs.zstd ];
+
       env = {
         CARGO_TARGET_DIR = "./target";
       };
