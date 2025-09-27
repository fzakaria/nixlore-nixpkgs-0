From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-ethereum: Add passthru.updateScript
Date: Sat, 27 Sep 2025 10:02:27 +0000
Message-ID: <446599.patch.34380241bd4c@nixpkgs.nixlore.dev>
In-Reply-To: <446599@nixpkgs.nixlore.dev>
References: <446599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446599/commits/34380241bd4cf77a34c8684ddb8d2a131d0a2a44
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ethereum/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/go-ethereum/package.nix b/pkgs/by-name/go/go-ethereum/package.nix
index dffb40750afa..58832d5f1add 100644
--- a/pkgs/by-name/go/go-ethereum/package.nix
+++ b/pkgs/by-name/go/go-ethereum/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   nixosTests,
 }:
 
@@ -58,6 +59,8 @@ buildGoModule rec {
 
   passthru.tests = { inherit (nixosTests) geth; };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     homepage = "https://geth.ethereum.org/";
     description = "Official golang implementation of the Ethereum protocol";
