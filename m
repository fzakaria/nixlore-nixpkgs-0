From: "1337" <pzarganitis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fabric-servers: inline older
Date: Mon, 11 Aug 2025 13:31:42 +0000
Message-ID: <432803.patch.59a1ed96c389@nixpkgs.nixlore.dev>
In-Reply-To: <432803@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803/commits/59a1ed96c3892d0f56883e9e73fc21dab5832f89
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/fabric-servers/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
index 03036ca4240c..12dd8cedcfc3 100644
--- a/pkgs/games/fabric-servers/default.nix
+++ b/pkgs/games/fabric-servers/default.nix
@@ -3,10 +3,9 @@
   lib,
 }:
 let
-  older = a: b: lib.versionOlder a.version b.version;
-  escapeVersion = builtins.replaceStrings [ "." ] [ "_" ];
+  escapeVersion = builtins.replaceString "." "_";
 
-  versions = builtins.sort older (lib.importJSON ./versions.json);
+  versions = builtins.sort (a: b: lib.versionOlder a.version b.version) (lib.importJSON ./versions.json);
   latest = lib.last versions;
 
   versions' = lib.listToAttrs (
