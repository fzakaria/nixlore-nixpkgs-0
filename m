From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sshwifty: switch to buildGoLatestModule
Date: Fri, 04 Sep 2026 09:45:17 +0000
Message-ID: <559841.patch.ac6fd03334b7@nixpkgs.nixlore.dev>
In-Reply-To: <559841@nixpkgs.nixlore.dev>
References: <559841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559841/commits/ac6fd03334b7fa89a76121bd7331d54e1590256f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sshwifty usually builds against the latest Go.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ss/sshwifty/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
index e6457beb947a..375df16da89e 100644
--- a/pkgs/by-name/ss/sshwifty/package.nix
+++ b/pkgs/by-name/ss/sshwifty/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGoLatestModule,
   fetchFromGitHub,
   fetchNpmDeps,
   nodejs,
@@ -9,7 +9,9 @@
   nixosTests,
   nix-update-script,
 }:
-buildGoModule (finalAttrs: {
+# Upstream updates regularly bump the minimum required Go version,
+# so let's build using the latest Go available in nixpkgs.
+buildGoLatestModule (finalAttrs: {
   pname = "sshwifty";
   version = "0.4.8-beta-release";
 
