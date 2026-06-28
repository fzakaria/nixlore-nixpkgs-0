From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: require big-parallel system feature
Date: Sun, 28 Jun 2026 02:34:20 +0000
Message-ID: <536180.patch.9714f07c1f6e@nixpkgs.nixlore.dev>
In-Reply-To: <536180@nixpkgs.nixlore.dev>
References: <536180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536180/commits/9714f07c1f6e4c7611533c6715eb899c63e08656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps schedule it onto a bigger build slot on hydra.
---
 pkgs/development/web/nodejs/nodejs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 5fd5eeac6919..1c099fb75fc8 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -683,6 +683,9 @@ let
         done
       '';
 
+      # reduces build time from ~90 to ~15 minutes on hydra
+      requiredSystemFeatures = [ "big-parallel" ];
+
       passthru.tests = {
         version = testers.testVersion {
           package = self;
