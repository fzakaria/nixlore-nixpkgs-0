From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: add support for static output for any libc
Date: Tue, 29 Sep 2026 03:23:15 +0000
Message-ID: <568099.patch.df249fb09ee1@nixpkgs.nixlore.dev>
In-Reply-To: <568099@nixpkgs.nixlore.dev>
References: <568099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568099/commits/df249fb09ee1c95f3c6956204bdc753b8edf1d02
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81280016f837ee2959fea85dbf7255f5d41b62ee)
---
 pkgs/stdenv/adapters.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index fb15a93de819..f5833ec85eeb 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -121,11 +121,16 @@ rec {
             )
         );
       }
-      // lib.optionalAttrs (stdenv0.hostPlatform.libc == "glibc") {
-        extraBuildInputs = (old.extraBuildInputs or [ ]) ++ [
-          pkgs.glibc.static
-        ];
-      }
+      // (
+        let
+          libc = stdenv0.cc.libc or null;
+        in
+        lib.optionalAttrs (libc != null && libc ? static) {
+          extraBuildInputs = (old.extraBuildInputs or [ ]) ++ [
+            libc.static
+          ];
+        }
+      )
     );
 
   # Return a modified stdenv that builds static libraries instead of
