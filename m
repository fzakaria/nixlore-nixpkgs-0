From: "threadexio" <pzarganitis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fabric-servers: fix for replaceString being removed from builtins
Date: Mon, 11 Aug 2025 13:31:43 +0000
Message-ID: <432803.patch.0bd0033932ba@nixpkgs.nixlore.dev>
In-Reply-To: <432803@nixpkgs.nixlore.dev>
References: <432803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432803/commits/0bd0033932baa3eae463ce3af4d5943838e02517
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fabric-servers/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/fabric-servers/default.nix b/pkgs/games/fabric-servers/default.nix
index 12dd8cedcfc3..dae64d73f0aa 100644
--- a/pkgs/games/fabric-servers/default.nix
+++ b/pkgs/games/fabric-servers/default.nix
@@ -3,9 +3,12 @@
   lib,
 }:
 let
-  escapeVersion = builtins.replaceString "." "_";
+  escapeVersion = lib.replaceString "." "_";
+
+  versions = lib.sort
+    (a: b: lib.versionOlder a.version b.version)
+    (lib.importJSON ./versions.json);
 
-  versions = builtins.sort (a: b: lib.versionOlder a.version b.version) (lib.importJSON ./versions.json);
   latest = lib.last versions;
 
   versions' = lib.listToAttrs (
