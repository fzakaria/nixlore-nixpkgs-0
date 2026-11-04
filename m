From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bitcoin: set meta.mainProgram
Date: Wed, 04 Nov 2026 19:44:39 +0000
Message-ID: <583299.patch.3dd5b256522c@nixpkgs.nixlore.dev>
In-Reply-To: <583299@nixpkgs.nixlore.dev>
References: <583299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583299/commits/3dd5b256522c79879dde9ec4d6b152dfd2c9d403
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcoin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bitcoin/package.nix b/pkgs/by-name/bi/bitcoin/package.nix
index 5a0077732ff7..d8142a8f3c3c 100644
--- a/pkgs/by-name/bi/bitcoin/package.nix
+++ b/pkgs/by-name/bi/bitcoin/package.nix
@@ -215,5 +215,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
+    mainProgram = if withGui then "bitcoin-qt" else "bitcoind";
   };
 })
