From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: clean up rebuild avoidance
Date: Sun, 22 Nov 2026 23:12:26 +0000
Message-ID: <591899.patch.fbefe2c255e1@nixpkgs.nixlore.dev>
In-Reply-To: <591899@nixpkgs.nixlore.dev>
References: <591899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591899/commits/fbefe2c255e183f166a261a33aba77c103816205
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/generic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index e50fae2fa9f9..e96a27233c4d 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -58,10 +58,9 @@ lib.extendMkDerivation {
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
