From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/stalwart: pin stalwart_0_15
Date: Sat, 14 Nov 2026 18:40:47 +0000
Message-ID: <588299.patch.0ced783f7f27@nixpkgs.nixlore.dev>
In-Reply-To: <588299@nixpkgs.nixlore.dev>
References: <588299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588299/commits/0ced783f7f27cae6bd159641d6f6065be456faba
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.stalwart doesn't exist when having a pkgs with allowAliases=false.
---
 nixos/tests/stalwart/stalwart-config.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
index 399b527ea1d4..c3c64f4a6876 100644
--- a/nixos/tests/stalwart/stalwart-config.nix
+++ b/nixos/tests/stalwart/stalwart-config.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ pkgs, lib, ... }:
 
 let
   certs = import ../common/acme/server/snakeoil-certs.nix;
@@ -9,6 +9,7 @@ in
 
   services.stalwart = {
     enable = true;
+    package = pkgs.stalwart_0_15;
 
     stateVersion = lib.trivial.release; # Only for the test; please don't do in production
 
