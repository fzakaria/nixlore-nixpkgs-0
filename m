From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echidna: mark as broken
Date: Mon, 24 Nov 2025 13:59:05 +0000
Message-ID: <464586.patch.5f5be14721a7@nixpkgs.nixlore.dev>
In-Reply-To: <464586@nixpkgs.nixlore.dev>
References: <464586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464586/commits/5f5be14721a739c08b742f0bbf0e0efa05f7cb7f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a top-level haskell package, so it's not marked broken
automatically at the end of haskell-updates cycles. It has been failing
since October now, so it's time to mark it as broken.
---
 pkgs/by-name/ec/echidna/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
index ca4ca1d3c090..bb3db8743a1c 100644
--- a/pkgs/by-name/ec/echidna/package.nix
+++ b/pkgs/by-name/ec/echidna/package.nix
@@ -127,4 +127,6 @@ haskellPackages.mkDerivation rec {
   ];
   platforms = lib.platforms.unix;
   mainProgram = "echidna";
+  # Fails to build since https://hydra.nixos.org/build/313316669/nixlog/2
+  broken = true;
 }
