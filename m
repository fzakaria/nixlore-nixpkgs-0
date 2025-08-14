From: "ZHAO JinXiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: add versionCheckHook
Date: Thu, 14 Aug 2025 13:45:49 +0000
Message-ID: <433674.patch.398ecf8004fd@nixpkgs.nixlore.dev>
In-Reply-To: <433674@nixpkgs.nixlore.dev>
References: <433674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433674/commits/398ecf8004fd1df8f8de7d684700570b75083362
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 6ced512b876f..818e233ce76e 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -24,6 +24,7 @@
   rustc,
   cargo,
   rustPlatform,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -151,6 +152,13 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
     $NIX_BUILD_TOP/$sourceRoot/build/programs/clickhouse local --query 'SELECT 1' | grep 1
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/clickhouse";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   # Builds in 7+h with 2 cores, and ~20m with a big-parallel builder.
   requiredSystemFeatures = [ "big-parallel" ];
 
