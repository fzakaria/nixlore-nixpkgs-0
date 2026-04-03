From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] victoriametrics: use buildGo126Module on release-25.11
Date: Fri, 03 Apr 2026 06:43:21 +0000
Message-ID: <506223.patch.1b6b63700c85@nixpkgs.nixlore.dev>
In-Reply-To: <506223@nixpkgs.nixlore.dev>
References: <506223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506223/commits/1b6b63700c8526b52c6a4bd01efd24d853a0fe39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildGoModule defaults to a Go version too old for this package.
Restore buildGo126Module which was used before the update.

Not-cherry-picked-because: this is a patch on top of the cherry-picked
commit
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 9738e911cccd..043868117810 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   nixosTests,
   withServer ? true, # the actual metrics server
@@ -11,7 +11,7 @@
   withVmctl ? true, # vmctl is used to migrate time series
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "VictoriaMetrics";
   version = "1.139.0";
 
