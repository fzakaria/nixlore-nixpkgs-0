From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipcat: Fix build failing to find libgit2
Date: Mon, 09 Nov 2026 18:03:19 +0000
Message-ID: <585611.patch.2f9ccb403af1@nixpkgs.nixlore.dev>
In-Reply-To: <585611@nixpkgs.nixlore.dev>
References: <585611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585611/commits/2f9ccb403af17a4c1e87f3f3e88196c039c4b2ef
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/cl/clipcat/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cl/clipcat/package.nix b/pkgs/by-name/cl/clipcat/package.nix
index 316bc037bd72..100e3948e0ef 100644
--- a/pkgs/by-name/cl/clipcat/package.nix
+++ b/pkgs/by-name/cl/clipcat/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   fetchpatch,
   rustPlatform,
+  libgit2,
+  pkg-config,
   protobuf,
   installShellFiles,
   writableTmpDirAsHomeHook,
@@ -40,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-YYlNH95A2aGVWd0vw2vmTMXTA3ornCBHbcFrg59uh3I=";
 
   nativeBuildInputs = [
+    pkg-config
     protobuf
     installShellFiles
   ]
@@ -49,6 +52,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  buildInputs = [
+    libgit2
+  ];
+
   checkFlags = [
     # Some test cases interact with X11, skip them
     "--skip=test_x11_clipboard"
