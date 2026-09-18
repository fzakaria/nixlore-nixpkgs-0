From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freeipmi: add ipmi exporter nixos test to passthru.tests
Date: Fri, 18 Sep 2026 03:44:08 +0000
Message-ID: <564427.patch.709c64ef6197@nixpkgs.nixlore.dev>
In-Reply-To: <564427@nixpkgs.nixlore.dev>
References: <564427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564427/commits/709c64ef61977568e40819af48443b80c01b23f8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeipmi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
index 6c78125668c9..423225cfc444 100644
--- a/pkgs/by-name/fr/freeipmi/package.nix
+++ b/pkgs/by-name/fr/freeipmi/package.nix
@@ -7,6 +7,7 @@
   libgcrypt,
   readline,
   libgpg-error,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipmi; };
+
   meta = {
     description = "Implementation of the Intelligent Platform Management Interface";
 
