From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] corundum: drop broken updateScript
Date: Tue, 10 Nov 2026 05:35:15 +0000
Message-ID: <585926.patch.fd8ab5739a5f@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/fd8ab5739a5f70072fe63176386b1a7162d3e45f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/co/corundum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corundum/package.nix b/pkgs/by-name/co/corundum/package.nix
index 6a7223f2e4a3..ef8880aadc2c 100644
--- a/pkgs/by-name/co/corundum/package.nix
+++ b/pkgs/by-name/co/corundum/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   bundlerApp,
-  bundlerUpdateScript,
 }:
 
 bundlerApp {
@@ -9,7 +8,8 @@ bundlerApp {
   gemdir = ./.;
   exes = [ "corundum-skel" ];
 
-  passthru.updateScript = bundlerUpdateScript "corundum";
+  # Last release was in 2019 and it requires bundler ~> 1.10, so bundlerUpdateScript fails
+  passthru.updateScript = null;
 
   meta = {
     description = "Tool and libraries for maintaining Ruby gems";
