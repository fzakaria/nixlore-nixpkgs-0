From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: clean up rebuild avoidance
Date: Tue, 24 Nov 2026 15:41:05 +0000
Message-ID: <592625.patch.257152458e5d@nixpkgs.nixlore.dev>
In-Reply-To: <592625@nixpkgs.nixlore.dev>
References: <592625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592625/commits/257152458e5d49c5e62c050b82a8bf1afe58f928
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbefe2c255e183f166a261a33aba77c103816205)
---
 pkgs/development/compilers/go/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index f9b6aec36897..157a84ca4cb7 100644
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
