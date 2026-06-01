From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: add `extraEnv` input
Date: Mon, 01 Jun 2026 19:24:37 +0000
Message-ID: <526841.patch.61aa0b00f7ca@nixpkgs.nixlore.dev>
In-Reply-To: <526841@nixpkgs.nixlore.dev>
References: <526841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526841/commits/61aa0b00f7caf0918a3bae93251f356e0a066e47
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables to pass to Heroic.

For example:

    pkgs.heroic.override {
      extraEnv.PROTON_ENABLE_WAYLAND = true;
    }

Adds feature parity with `steam` package.

(cherry picked from commit 6b9bf6240fde3f62a492f0c444e81bb557e3b685)
---
 pkgs/by-name/he/heroic/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index 4884a733ecd1..d8034bceb24f 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -3,6 +3,7 @@
   heroic-unwrapped,
   extraPkgs ? pkgs: [ ],
   extraLibraries ? pkgs: [ ],
+  extraEnv ? { },
 }:
 
 steam.buildRuntimeEnv {
@@ -12,7 +13,7 @@ steam.buildRuntimeEnv {
   runScript = "heroic";
 
   extraPkgs = pkgs: [ heroic-unwrapped ] ++ extraPkgs pkgs;
-  inherit extraLibraries;
+  inherit extraLibraries extraEnv;
 
   extraInstallCommands = ''
     mkdir -p $out/share
