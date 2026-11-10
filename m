From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: fix build with system libs
Date: Tue, 10 Nov 2026 17:01:58 +0000
Message-ID: <586257.patch.e175d755c33a@nixpkgs.nixlore.dev>
In-Reply-To: <586257@nixpkgs.nixlore.dev>
References: <586257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586257/commits/e175d755c33aa8a17cdb208ba22e69f4fe754dae
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken by https://github.com/NixOS/nixpkgs/pull/537108
---
 pkgs/development/python-modules/vllm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index bfdbb91234fb..5be096c1a3ea 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgs,
   python,
   buildPythonPackage,
   fetchFromGitHub,
@@ -31,6 +32,7 @@
   onednn,
   numactl,
   llvmPackages,
+  oniguruma,
 
   # dependencies
   aioprometheus,
@@ -484,7 +486,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
+    pkgs.zstd
   ]
   ++ lib.optionals cpuSupport [
     onednn
