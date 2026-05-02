From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-atlas-exporter: 1.0.4 -> 1.0.5, finalAttrs, tag naming change
Date: Sat, 02 May 2026 13:55:21 +0000
Message-ID: <515875.patch.ea2383c44c17@nixpkgs.nixlore.dev>
In-Reply-To: <515875@nixpkgs.nixlore.dev>
References: <515875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515875/commits/ea2383c44c17ac8de11b525dde906c9f53398f33
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/czerwonk/atlas_exporter/compare/1.0.4...v1.0.5
Changelog: https://github.com/czerwonk/atlas_exporter/releases/tag/v1.0.5
---
 .../pr/prometheus-atlas-exporter/package.nix      | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix b/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
index 1ec66d08a9cb..f16de12159ba 100644
--- a/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-atlas-exporter/package.nix
@@ -4,24 +4,27 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "atlas-exporter";
-  version = "1.0.4";
+  version = "1.0.5";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "czerwonk";
     repo = "atlas_exporter";
-    rev = version;
-    sha256 = "sha256-vhUhWO7fQpUHT5nyxbT8AylgUqDNZRSb+EGRNGZJ14E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GvjZhQsKR0qqSnfHarLct1z5BdusvODLnVxOtZCLAXo=";
   };
 
-  vendorHash = "sha256-tR+OHxj/97AixuAp0Kx9xQsKPAxpvF6hDha5BgMBha0=";
+  vendorHash = "sha256-Wq1rMkKfGiLG3qIL51VZoUWIsb3ANs1p81g94iYNJwE=";
 
   meta = {
     description = "Prometheus exporter for RIPE Atlas measurement results";
     mainProgram = "atlas_exporter";
     homepage = "https://github.com/czerwonk/atlas_exporter";
+    changelog = "https://github.com/czerwonk/atlas_exporter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ clerie ];
   };
-}
+})
