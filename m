From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] _1password-gui: refactor
Date: Wed, 10 Sep 2025 18:42:56 +0000
Message-ID: <441853.patch.274846d9cb1f@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853/commits/274846d9cb1fbd64677e3794c54034c402102dd7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now done by lib.makeOverridable already.
---
 pkgs/by-name/_1/_1password-gui/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
index b1f68bf68035..0af3e1f31c27 100644
--- a/pkgs/by-name/_1/_1password-gui/package.nix
+++ b/pkgs/by-name/_1/_1password-gui/package.nix
@@ -4,8 +4,6 @@
   channel ? "stable",
   fetchurl,
   lib,
-  # This is only relevant for Linux, so we need to pass it through
-  polkitPolicyOwners ? [ ],
 }:
 
 let
@@ -63,6 +61,5 @@ else
       version
       src
       meta
-      polkitPolicyOwners
       ;
   }
