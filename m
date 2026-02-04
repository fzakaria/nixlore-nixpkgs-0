From: "rwxd" <git@rwxd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oxidized-exporter: add passthru.updateScript
Date: Wed, 04 Feb 2026 15:32:12 +0000
Message-ID: <486949.patch.1d320592b5dc@nixpkgs.nixlore.dev>
In-Reply-To: <486949@nixpkgs.nixlore.dev>
References: <486949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486949/commits/1d320592b5dc490394563750d45169ab378b9261
X-GitHub-Login: rwxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized-exporter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ox/oxidized-exporter/package.nix b/pkgs/by-name/ox/oxidized-exporter/package.nix
index 40ab896b3d77..92522d8cf4b6 100644
--- a/pkgs/by-name/ox/oxidized-exporter/package.nix
+++ b/pkgs/by-name/ox/oxidized-exporter/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -17,6 +18,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-+PwVigu/9rDkFlGtgr+OOL+N+EOgcLab2Rla33HYBGI=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Prometheus exporter for Oxidized";
     homepage = "https://github.com/akquinet/oxidized-exporter";
