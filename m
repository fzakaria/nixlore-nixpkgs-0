From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redlib: add ryand56 as maintainer
Date: Thu, 14 May 2026 22:15:06 +0000
Message-ID: <520226.patch.75542d7d227b@nixpkgs.nixlore.dev>
In-Reply-To: <520226@nixpkgs.nixlore.dev>
References: <520226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520226/commits/75542d7d227baeafc549bec802425462f25904c7
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/redlib.nix             | 9 ++++-----
 pkgs/by-name/re/redlib/package.nix | 1 +
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/redlib.nix b/nixos/tests/redlib.nix
index 3046f074e084..205b9c644b2f 100644
--- a/nixos/tests/redlib.nix
+++ b/nixos/tests/redlib.nix
@@ -1,14 +1,13 @@
-{ lib, pkgs, ... }:
+{ pkgs, ... }:
 let
   certs = import redlib/snakeoil-certs.nix;
   redditDomain = certs.domain;
 in
 {
   name = "redlib";
-  meta.maintainers = with lib.maintainers; [
-    bpeetz
-    Guanran928
-  ];
+  meta = {
+    inherit (pkgs.redlib.meta) maintainers;
+  };
 
   nodes.machine = {
     # The test will hang if Redlib can't initialize its OAuth client, so we
diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 0de882b4a269..50fadabf6514 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -89,6 +89,7 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [
       bpeetz
       Guanran928
+      ryand56
     ];
   };
 }
