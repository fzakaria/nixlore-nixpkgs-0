From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl, openssl_3_5, openssl_4_1: deactivate test_afalg
Date: Thu, 29 Oct 2026 23:14:22 +0000
Message-ID: <580719.patch.b2ff0bc00a78@nixpkgs.nixlore.dev>
In-Reply-To: <580719@nixpkgs.nixlore.dev>
References: <580719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580719/commits/b2ff0bc00a78ec4cf73976fc14592d62ef94671f
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test requires afalg and fails when it is not available
---
 pkgs/development/libraries/openssl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index e2a921322408..6ef00bfec568 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -256,6 +256,7 @@ let
 
       enableParallelBuilding = true;
 
+      checkFlags = [ "TESTS=-test_afalg" ];
       doCheck = true;
       preCheck = ''
         patchShebangs util
