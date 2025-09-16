From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: fix pkgsStatic build
Date: Tue, 16 Sep 2025 08:20:06 +0000
Message-ID: <443365.patch.08ff59ae8495@nixpkgs.nixlore.dev>
In-Reply-To: <443365@nixpkgs.nixlore.dev>
References: <443365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443365/commits/08ff59ae8495c9b9a9fbd183ed47212db3d5a514
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 3d3df1df4dc7..642159e10f6f 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -65,8 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     in
     ''
       moveToOutput lib $dev
-      ${lib.optionalString (!enableShared) "rm $dev/lib/*.so{,.*}"}
-      ${lib.optionalString (!enableStatic) "rm $dev/lib/*.a"}
+      ${lib.optionalString (!enableShared) "rm -f $dev/lib/*.so{,.*}"}
+      ${lib.optionalString (!enableStatic) "rm -f $dev/lib/*.a"}
 
       # copy the build.rs generated c-api headers
       # https://github.com/rust-lang/cargo/issues/9661
