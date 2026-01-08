From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/pocket-id: set ENCRYPTION_KEY in test
Date: Thu, 08 Jan 2026 01:02:51 +0000
Message-ID: <477919.patch.c3c16e4b0fc4@nixpkgs.nixlore.dev>
In-Reply-To: <477919@nixpkgs.nixlore.dev>
References: <477919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477919/commits/c3c16e4b0fc4e72e96cae2cb29c10697514ade24
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable will be required in version 2.
---
 nixos/tests/pocket-id.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/pocket-id.nix b/nixos/tests/pocket-id.nix
index 7f2a4a8255f8..bbef7e3c6dcf 100644
--- a/nixos/tests/pocket-id.nix
+++ b/nixos/tests/pocket-id.nix
@@ -1,5 +1,9 @@
-{ lib, ... }:
+{ pkgs, lib, ... }:
 
+let
+  # !!! Don't do this with real keys. The /nix store is world-readable!
+  ENCRYPTION_KEY = pkgs.writeText "pocket-id-encryption-key" "SUeAyRRFZ1uf03ClOE+o++BVENSE/Ptb9YFRF2Sk+zM=";
+in
 {
   name = "pocket-id";
   meta.maintainers = with lib.maintainers; [
@@ -16,6 +20,9 @@
           settings = {
             PORT = 10001;
           };
+          credentials = {
+            inherit ENCRYPTION_KEY;
+          };
         };
       };
 
@@ -32,6 +39,9 @@
             DB_PROVIDER = "postgres";
             DB_CONNECTION_STRING = "host=/run/postgresql user=${username} database=${username}";
           };
+          credentials = {
+            inherit ENCRYPTION_KEY;
+          };
         };
 
         services.postgresql = {
