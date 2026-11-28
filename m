From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] peakperf: fix cuda build
Date: Sat, 28 Nov 2026 19:45:06 +0000
Message-ID: <594689.patch.9bb64bdba12f@nixpkgs.nixlore.dev>
In-Reply-To: <594689@nixpkgs.nixlore.dev>
References: <594689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594689/commits/9bb64bdba12f4588b806ce0df69fefa9458adf66
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pe/peakperf/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
index f453348de53d..847f7a22278b 100644
--- a/pkgs/by-name/pe/peakperf/package.nix
+++ b/pkgs/by-name/pe/peakperf/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   config,
   enableCuda ? config.cudaSupport,
@@ -26,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ILClzqjjQmk0Quk27XYMH5Dq6hQg+YHNscQwwxF2JI4=";
   };
 
+  patches = [
+    # https://github.com/Dr-Noob/peakperf/pull/35
+    (fetchpatch {
+      url = "https://github.com/Dr-Noob/peakperf/commit/b5a225e60aa94f80e50037671e1d9e3d4946fe14.patch";
+      hash = "sha256-6IwDcPjohj25AX+JH7DefXJVQhxKWxuUpCL67Lfk6Jk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     installShellFiles
@@ -40,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     cudaPackages.cuda_nvml_dev
   ];
 
+  cmakeFlags = lib.optionals enableCuda [
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
+  ];
+
   postInstall = ''
     installManPage ${finalAttrs.src}/peakperf.1
   '';
