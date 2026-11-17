From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] nixos/etc: run python with -P
Date: Tue, 17 Nov 2026 18:55:44 +0000
Message-ID: <589612.patch.4c723c2c8825@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/4c723c2c88257f3c2040fbdd3c12feaeeb95b22b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/system/etc/etc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index cfed543714ea..d680e7215c9c 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -417,7 +417,7 @@ in
       let
         etcJson = pkgs.writeText "etc-json" (builtins.toJSON etc');
         etcDump = pkgs.runCommandLocal "etc-dump" { } ''
-          ${lib.getExe pkgs.buildPackages.python3} ${./build-composefs-dump.py} ${etcJson} > $out
+          ${lib.getExe pkgs.buildPackages.python3} -P ${./build-composefs-dump.py} ${etcJson} > $out
         '';
       in
       pkgs.runCommandLocal "etc-metadata.erofs"
