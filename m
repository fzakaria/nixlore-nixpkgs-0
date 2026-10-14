From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osv-scanner: use buildGo127Module
Date: Wed, 14 Oct 2026 19:12:17 +0000
Message-ID: <574107.patch.dccef7f0f97f@nixpkgs.nixlore.dev>
In-Reply-To: <574107@nixpkgs.nixlore.dev>
References: <574107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574107/commits/dccef7f0f97f675e9b9c77362b2d81938998b3c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's go.mod can require a newer Go release than what Nixpkgs
currently packages, e.g. osv-scanner 2.6.0 requires go >= 1.27.0 while
Nixpkgs currently ships Go 1.26.7 by default. Building with
buildGo127Module pins the toolchain used for this package to 1.27
directly, so future version bumps don't hit a GOTOOLCHAIN=local
failure. No functional change at the currently pinned version (2.5.1).

(cherry picked from commit 25f733f7ad94407cd329b22ea516c6fab3632a61)
---
 pkgs/by-name/os/osv-scanner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
index 98fd61c65144..3959d6de4534 100644
--- a/pkgs/by-name/os/osv-scanner/package.nix
+++ b/pkgs/by-name/os/osv-scanner/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   testers,
   osv-scanner,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "osv-scanner";
   version = "2.3.3";
 
