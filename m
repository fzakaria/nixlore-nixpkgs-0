From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] freeradius: run networkmanager eap tests in passthru
Date: Sun, 02 Aug 2026 00:44:47 +0000
Message-ID: <548280.patch.1747ed63a0e6@nixpkgs.nixlore.dev>
In-Reply-To: <548280@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280/commits/1747ed63a0e6bb5ed4a975447d698b724b985f26
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They regressed in one of the last updates, so lets hook them up here.
---
 pkgs/by-name/fr/freeradius/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fr/freeradius/package.nix b/pkgs/by-name/fr/freeradius/package.nix
index 3aa2e394b9f5..638c4c0b677c 100644
--- a/pkgs/by-name/fr/freeradius/package.nix
+++ b/pkgs/by-name/fr/freeradius/package.nix
@@ -32,6 +32,7 @@
   sqlite,
   withYubikey ? false,
   libyubikey,
+  nixosTests,
 }:
 
 assert withRest -> withJson;
@@ -101,6 +102,13 @@ stdenv.mkDerivation rec {
     "doc"
   ];
 
+  passthru.tests = {
+    inherit (nixosTests.networking.networkmanager)
+      eap
+      eapFiles
+      ;
+  };
+
   meta = {
     homepage = "https://freeradius.org/";
     description = "Modular, high performance free RADIUS suite";
