From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/tests/radicle: add radicle team as maintainer
Date: Mon, 30 Mar 2026 18:07:18 +0000
Message-ID: <505062.patch.bce75d3133de@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/bce75d3133de877f8d9f9538c58bf83a8b655b68
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 970a3308f078bc911e6b344702be012fb0363ed0)
---
 nixos/tests/radicle.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
index 174d3d48b50d..f66f1b64dc1c 100644
--- a/nixos/tests/radicle.nix
+++ b/nixos/tests/radicle.nix
@@ -2,7 +2,7 @@
 # and verifies that an alice peer can host a repository on the seed,
 # and that a bob peer can send alice a patch via the seed.
 
-{ pkgs, ... }:
+{ lib, pkgs, ... }:
 
 let
   # The Node ID depends on nodes.seed.services.radicle.privateKeyFile
@@ -63,13 +63,7 @@ in
 {
   name = "radicle";
 
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      defelo
-      julm
-      lorenzleutgeb
-    ];
-  };
+  meta.maintainers = lib.teams.radicle.members;
 
   nodes = {
     seed =
