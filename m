From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumdl: use system aws-lc and jemalloc
Date: Fri, 30 Oct 2026 01:20:20 +0000
Message-ID: <580766.patch.39550be7788c@nixpkgs.nixlore.dev>
In-Reply-To: <580766@nixpkgs.nixlore.dev>
References: <580766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580766/commits/39550be7788ce8b388fdb4aea3896a22f29f583f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumdl/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 544138aa0325..98c67760d7cd 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -3,7 +3,10 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  pkg-config,
   gitMinimal,
+  rust-jemalloc-sys,
+  aws-lc,
   stdenv,
   versionCheckHook,
   nix-update-script,
@@ -30,12 +33,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
   ];
 
   nativeCheckInputs = [
     gitMinimal
   ];
 
+  buildInputs = [
+    rust-jemalloc-sys
+  ];
+
+  checkInputs = [
+    aws-lc
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   useNextest = true;
