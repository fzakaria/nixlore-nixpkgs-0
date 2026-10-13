From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openssl: fix missing patch
Date: Tue, 13 Oct 2026 15:51:08 +0000
Message-ID: <573638.patch.35cf13306827@nixpkgs.nixlore.dev>
In-Reply-To: <573638@nixpkgs.nixlore.dev>
References: <573638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573638/commits/35cf13306827f5181af06bcdf941e039297b7d13
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch was removed in a commit shortly before reference to it was
added with the specification of openssl_3_5 as an LTS package. The
removal noted that the patch was no longer necessary as it had been
upstreamed. The remaining reference to it causes building
pkgsCross.mingwW64.openssl to fail as the patch file is not present.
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
