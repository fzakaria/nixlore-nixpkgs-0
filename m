From: "YanWQ-monad" <YanWQmonad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-qbittorrent-exporter: 1.13.0 -> 2.0.1
Date: Tue, 09 Jun 2026 00:13:59 +0000
Message-ID: <529710.patch.6d7f518294bf@nixpkgs.nixlore.dev>
In-Reply-To: <529710@nixpkgs.nixlore.dev>
References: <529710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529710/commits/6d7f518294bfd194b15a59dd651ab9e3bd222b5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 853ad2dfd7a02eb2a1fa282f5f25c42a63e1ba22)
---
 .../pr/prometheus-qbittorrent-exporter/package.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
index 08b3c0e5969c..b002ac2bfdc3 100644
--- a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
@@ -6,23 +6,25 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-qbittorrent-exporter";
-  version = "1.13.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "martabal";
     repo = "qbittorrent-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ivHTGj2+6c23KW5aT5a8NFzUxV13u0y9UnHttZYTkuA=";
+    hash = "sha256-bVfYDIT3FMCFs/p+fFwm+xKiqbffPJ26Z2KFmBlqMjg=";
   };
-  sourceRoot = "${finalAttrs.src.name}/src";
 
-  vendorHash = "sha256-FHKt2QpvianVVbAJUcaou/+Ok69a8NbkM7ymVgxUi0I=";
+  vendorHash = "sha256-vw4uwQt/PI8yl81NC3wAdgCiPacg/Pmv2MNlnR9Y/v0=";
 
   ldflags = [
     "-s"
     "-X 'qbit-exp/app.version=v${finalAttrs.version}'"
   ];
 
+  # Tests create a local http server
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
