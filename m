From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nixos-rebuild-target-host: fix
Date: Wed, 25 Mar 2026 16:25:15 +0000
Message-ID: <503423.patch.3ee50e776046@nixpkgs.nixlore.dev>
In-Reply-To: <503423@nixpkgs.nixlore.dev>
References: <503423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503423/commits/3ee50e77604656409569e5401f4fce65f240aea4
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay is no longer needed/possible since #495501
---
 nixos/tests/nixos-rebuild-target-host.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 7351692fdfd9..c37c4ce2ee76 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -122,14 +122,6 @@
                 forceInstall = true;
               };
 
-              nixpkgs.overlays = [
-                (final: prev: {
-                  # Set tmpdir inside nixos-rebuild-ng to test
-                  # "Deploy works with very long TMPDIR"
-                  nixos-rebuild-ng = prev.nixos-rebuild-ng.override { withTmpdir = "/tmp"; };
-                })
-              ];
-
               # this will be asserted
               networking.hostName = "${hostname}";
             }
