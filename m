From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: make `meta.platforms` an intersection of given platforms and Go's ones
Date: Fri, 31 Oct 2025 17:05:57 +0000
Message-ID: <457308.patch.e307c274222d@nixpkgs.nixlore.dev>
In-Reply-To: <457308@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308/commits/e307c274222dc97b03c0d73b5580d4ef7d88a174
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from `buildRustPackage`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L165-L169
---
 pkgs/build-support/go/module.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index c1c644e4294e..65a9696b9dcc 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -406,10 +406,9 @@ lib.extendMkDerivation {
       }
       // passthru;
 
-      meta = {
+      meta = meta // {
         # Add default meta information.
-        platforms = go.meta.platforms or lib.platforms.all;
-      }
-      // meta;
+        platforms = lib.intersectLists meta.platforms or lib.platforms.all go.meta.platforms;
+      };
     };
 }
