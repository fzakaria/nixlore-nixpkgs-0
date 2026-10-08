From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-nvidia-gpu-exporter: use autoAddDriverRunpath to allow nvml collection
Date: Thu, 08 Oct 2026 16:52:56 +0000
Message-ID: <571798.patch.6ecafcf1719e@nixpkgs.nixlore.dev>
In-Reply-To: <571798@nixpkgs.nixlore.dev>
References: <571798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571798/commits/6ecafcf1719ecfa03cae04e28dd8cabc9f9d443c
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:GPT-5.6 Luna
Copilot-Session: ed4679b1-c619-47ff-a855-276daba3724b
---
 .../pr/prometheus-nvidia-gpu-exporter/package.nix   | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
index 5c6e5b0f0c85..7288e7ed6c04 100644
--- a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  autoAddDriverRunpath,
   buildGo127Module,
   fetchFromGitHub,
 }:
@@ -8,7 +10,7 @@ buildGo127Module (finalAttrs: {
   pname = "prometheus-nvidia-gpu-exporter";
   version = "1.15.1";
 
-  env.CGO_ENABLED = 0;
+  env.CGO_ENABLED = if stdenv.hostPlatform.isLinux then "1" else "0";
 
   src = fetchFromGitHub {
     owner = "utkuozdemir";
@@ -19,18 +21,23 @@ buildGo127Module (finalAttrs: {
 
   vendorHash = "sha256-9CPuhBDi8PnYyFYmW5XbutpRrA7ukPDiXCH4+94b9/o=";
 
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoAddDriverRunpath;
+
+  # go-nvml loads the driver at runtime and guards optional symbols before use.
+  hardeningDisable = lib.optional stdenv.hostPlatform.isLinux "bindnow";
+
   ldflags = [
     "-s"
     "-w"
     "-X=github.com/prometheus/common/version.Version=${finalAttrs.version}"
     "-X=github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
     "-X=github.com/prometheus/common/version.Branch=${finalAttrs.src.rev}"
-    "-X=github.com/prometheus/common/version.BuildUser=goreleaser"
+    "-X=github.com/prometheus/common/version.BuildUser=nixbld@nixpkgs"
     "-X=github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
   ];
 
   meta = {
-    description = "Nvidia GPU exporter for prometheus using nvidia-smi binary";
+    description = "Nvidia GPU exporter for prometheus using nvidia-smi binary or NVML";
     homepage = "https://github.com/utkuozdemir/nvidia_gpu_exporter";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ck3d ];
