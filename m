From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] go: clean up rebuild avoidance
Date: Fri, 04 Dec 2026 11:45:16 +0000
Message-ID: <597473.patch.13714635fdc2@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/13714635fdc2ef8bcd8ddbde8e2762f8c5bfc0bf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114516.PVO4lQTPRRvgKz8L-dsBkTiGAgQ3P0F08VHrQWRNIb8@z>

(cherry picked from commit fbefe2c255e183f166a261a33aba77c103816205)
---
 pkgs/development/compilers/go/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 3dfc314404ce..990ecfe5c82f 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -64,10 +64,9 @@ lib.extendMkDerivation {
           inherit tzdata;
         })
         ./remove-tools-1.11.patch
+        ./go-env-go_ldso.patch
       ]
-      ++ patches
-      # Rebuild avoidance
-      ++ [ ./go-env-go_ldso.patch ];
+      ++ patches;
 
       env = {
         # These control the architectures we're building the toolchain itself for in make.bash.
