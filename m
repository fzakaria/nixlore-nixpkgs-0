From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] julia_112: fix build w/ glibc-2.44
Date: Tue, 22 Sep 2026 08:07:45 +0000
Message-ID: <565771.patch.31ac3588b2f2@nixpkgs.nixlore.dev>
In-Reply-To: <565771@nixpkgs.nixlore.dev>
References: <565771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565771/commits/31ac3588b2f2a286288c9ac881937b724dd833e8
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 7f915cb139e8..98f97bcd2c2c 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -104,7 +104,16 @@ in
       (import ./generic.nix {
         version = "1.12.7";
         hash = "sha256-XH2Ft3HeMYXuyp+8LmFz2Lz2109oQYYiqenEOtdSr1E=";
-        patches = lib.optionals stdenv.hostPlatform.isDarwin [
+        patches = [
+          # stackwalk: derive glibc longjmp pointer mangling
+          # https://github.com/JuliaLang/julia/pull/62777
+          # Probably not needed after the next release on this branch (1.12.8+)
+          (fetchpatch2 {
+            url = "https://github.com/JuliaLang/julia/commit/3e2d8ff4d016f425a894113b7b77cc3b9dcb1cec.patch";
+            hash = "sha256-Tm5DmTGKSuUl+gAwp4WhBFK83UEho5uUzwMpiSH132o=";
+          })
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
           ./patches/1.12/0001-zlib-rpath.patch
           ./patches/1.12/0002-lbt-blas-detection.patch
         ];
