From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl_3_5: drop the missing MinGW patch
Date: Wed, 14 Oct 2026 10:35:24 +0000
Message-ID: <573964.patch.bf4259af941e@nixpkgs.nixlore.dev>
In-Reply-To: <573964@nixpkgs.nixlore.dev>
References: <573964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573964/commits/bf4259af941e319ff0b4bf41375643bcd9ad5d4a
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

714f328f9496 (openssl: fix 3.6.1 build on mingw) deleted
`3.5/fix-mingw-linking.patch`, but c1d68ce984c2 (openssl_3_5: init at
3.5.5) then carried over the reference to it. Every MinGW package
depending on `openssl` has failed to evaluate since:

    error: path '.../openssl/3.5/fix-mingw-linking.patch' does not exist

The patch was never for 3.5, and should not have been in the `3.5/`
directory: fdd903c161dd (openssl: fix mingwW64 build) added it for
`openssl_3_6` (3.6.0), to adjust `test_n` in `test/bioprinttest.c`, a `%n`
test that 3.5.8 does not have. 3.6.1 has the fix upstream. Drop the
reference.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/openssl/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index db07f3f7cc3d..83f8bc57ee5a 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -431,9 +431,6 @@ in
         else
           ./3.5/use-etc-ssl-certs.patch
       )
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [
-      ./3.5/fix-mingw-linking.patch
     ];
 
     withDocs = true;
