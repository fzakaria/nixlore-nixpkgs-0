From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cramjam: fix system libs
Date: Sun, 25 Oct 2026 15:05:35 +0000
Message-ID: <578844.patch.5dc88bc74300@nixpkgs.nixlore.dev>
In-Reply-To: <578844@nixpkgs.nixlore.dev>
References: <578844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578844/commits/5dc88bc743002408b7aaa2c9f64518181a6f88f2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/python-modules/cramjam/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                  | 4 +++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index ee023f979a2a..67230b6a4821 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pyprojectVersionPatchHook,
   rustPlatform,
+  pkg-config,
+  zstd,
 
   # tests
   hypothesis,
@@ -33,8 +35,11 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
     pyprojectVersionPatchHook
+    pkg-config
   ];
 
+  buildInputs = [ zstd ];
+
   nativeCheckInputs = [
     hypothesis
     numpy
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 378a677b40eb..290b2678130d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3779,7 +3779,9 @@ self: super: with self; {
 
   cram = callPackage ../development/python-modules/cram { };
 
-  cramjam = callPackage ../development/python-modules/cramjam { };
+  cramjam = callPackage ../development/python-modules/cramjam {
+    inherit (pkgs) zstd;
+  };
 
   crashtest = callPackage ../development/python-modules/crashtest { };
 
