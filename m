From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] julia_111: fix build w/ glibc-2.44
Date: Tue, 22 Sep 2026 08:07:44 +0000
Message-ID: <565771.patch.e4169dcd8fca@nixpkgs.nixlore.dev>
In-Reply-To: <565771@nixpkgs.nixlore.dev>
References: <565771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565771/commits/e4169dcd8fca955c2a934542a2cae1a651daf159
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 941ab55b24f1..7f915cb139e8 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -84,6 +84,15 @@ in
       (import ./generic.nix {
         version = "1.11.9";
         hash = "sha256-SX5jIfJfxQQfP2P5sCGtglFn+GZlOIyHgnQ3qrr8GSI=";
+        patches = [
+          # stackwalk: derive glibc longjmp pointer mangling
+          # https://github.com/JuliaLang/julia/pull/62776
+          # Probably not needed after the next release on this branch (1.11.10+)
+          (fetchpatch2 {
+            url = "https://github.com/JuliaLang/julia/commit/6144379071697e734d374530c412e6ae3cd4715b.patch";
+            hash = "sha256-OMZ+lvm8peyYQZE+jddcJpOfS/vtmu3I06WoOplf704=";
+          })
+        ];
       })
       {
         stdenv = gcc14Stdenv;
