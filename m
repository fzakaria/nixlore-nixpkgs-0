From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-dcgm-exporter: 4.3.1-4.4.0 -> 4.8.4
Date: Mon, 28 Sep 2026 04:39:03 +0000
Message-ID: <567739.patch.4a5c74aec375@nixpkgs.nixlore.dev>
In-Reply-To: <567739@nixpkgs.nixlore.dev>
References: <567739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567739/commits/4a5c74aec37522b479d6f30e0900feb4456e429b
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from the <dcgm-version>-<exporter-version> tag scheme
to a bare version, so track the tag directly. 4.8.4 vendors
NVIDIA/go-dcgm v1.4611.2, which targets DCGM 4.6.1 (bumped in the
previous commit).

go.mod now requires Go >= 1.27.1, so build with buildGo127Module.

https://github.com/NVIDIA/dcgm-exporter/releases/tag/4.8.4

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../pr/prometheus-dcgm-exporter/package.nix   | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
index ea877b581c35..d8a2c4c46008 100644
--- a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   autoAddDriverRunpath,
   dcgm,
 }:
-buildGoModule rec {
+buildGo127Module rec {
   pname = "dcgm-exporter";
 
-  # The first portion of this version string corresponds to a compatible DCGM
-  # version.
-  version = "4.3.1-4.4.0"; # N.B: If you change this, update dcgm as well to the matching version.
+  version = "4.8.4"; # N.B: If you change this, update dcgm as well to the matching version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "dcgm-exporter";
     tag = version;
-    hash = "sha256-NafQWP1NxHTwmOND8ovy3oVia7qq0rCwZYE3VNlMBKQ=";
+    hash = "sha256-xyOWhORqdUeWnEXDlTLsAuWEPb3q9+ioGJObwysJFBk=";
   };
 
   env.CGO_LDFLAGS = "-ldcgm";
 
+  ldflags = [ "-X main.BuildVersion=${version}" ];
+
   buildInputs = [
     dcgm
   ];
@@ -29,7 +29,7 @@ buildGoModule rec {
   # symbols are available on startup.
   hardeningDisable = [ "bindnow" ];
 
-  vendorHash = "sha256-BfHC49Dzb4ArXK87JKD+aYEHR5HUS5NL0fEHa0jOCYM=";
+  vendorHash = "sha256-rAfObalba7d4euXDX407PfKASuxNQT2dBr2rg7BsmZo=";
 
   nativeBuildInputs = [
     autoAddDriverRunpath
@@ -38,6 +38,15 @@ buildGoModule rec {
   # Tests try to interact with running DCGM service.
   doCheck = false;
 
+  # Ship the upstream metric-counter CSVs (--collectors) alongside the binary.
+  # See https://github.com/NVIDIA/dcgm-exporter/issues/684.
+  postInstall = ''
+    install -Dm444 -t "$out/share/dcgm-exporter" \
+      etc/default-counters.csv \
+      etc/dcp-metrics-included.csv \
+      etc/1.x-compatibility-metrics.csv
+  '';
+
   postFixup = ''
     patchelf --add-needed libnvidia-ml.so "$out/bin/dcgm-exporter"
   '';
