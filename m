From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] nixos-vars: remove example entrypoints that reference the current nixpkgs by path
Date: Wed, 29 Jul 2026 18:52:05 +0000
Message-ID: <547171.patch.e25789010844@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/e257890108445f8fdcfaaaaa89467104209abfdd
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet was complaining about it...
---
 pkgs/by-name/ni/nixos-vars/example/default.nix |  8 --------
 pkgs/by-name/ni/nixos-vars/example/nixos.nix   | 10 ----------
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/default.nix
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/nixos.nix

diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
deleted file mode 100644
index aba09c8745dc..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-let
-  pkgs = import ../../../../.. { };
-in
-import ../nix_vars/nix/jsonify.nix {
-  config = import ./config;
-  pkgsTarget = pkgs;
-  pkgsHost = pkgs;
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/nixos.nix b/pkgs/by-name/ni/nixos-vars/example/nixos.nix
deleted file mode 100644
index dfa249ec03d7..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/nixos.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-# This is here for when I want to attempt to pass a pre-evaluated NixOS config
-# to the CLI.
-let
-  config = import ../../../../../nixos/lib/eval-config.nix {
-    modules = [
-      ./config.nix
-    ];
-  };
-in
-config
