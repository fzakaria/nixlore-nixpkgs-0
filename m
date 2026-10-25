From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl: drop withDocs flag
Date: Sun, 25 Oct 2026 18:46:40 +0000
Message-ID: <578935.patch.6abce5de4624@nixpkgs.nixlore.dev>
In-Reply-To: <578935@nixpkgs.nixlore.dev>
References: <578935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578935/commits/6abce5de4624cf905a55050ccaaa45e53aedc185
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was added back in 2018 when openssl 1.0.2 didn't need this, but
1.1.1 did; see commit 14087abe6a4a38fbd9c1a8865ce6c5ff0211e22b. for a
long time, all of our versions have set this to true, so just drop the
flag and assume it's always true.
---
 pkgs/development/libraries/openssl/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 9730c9f9b8cc..e2a921322408 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -46,7 +46,6 @@ let
       version,
       hash,
       patches ? [ ],
-      withDocs ? false,
       extraMeta ? { },
     }:
     stdenv.mkDerivation (finalAttrs: {
@@ -102,8 +101,8 @@ let
         "dev"
         "out"
         "man"
+        "doc"
       ]
-      ++ lib.optional withDocs "doc"
       # Separate output for the runtime dependencies of the static build.
       # Specifically, move OPENSSLDIR into this output, as its path will be
       # compiled into 'libcrypto.a'. This makes it a runtime dependency of
@@ -423,8 +422,6 @@ in
           ./3.5/use-etc-ssl-certs.patch
       )
     ];
-
-    withDocs = true;
   };
 
   openssl_4_1 = common {
@@ -448,7 +445,5 @@ in
           ./3.5/use-etc-ssl-certs.patch
       )
     ];
-
-    withDocs = true;
   };
 }
