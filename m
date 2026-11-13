From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kache: add cargo and rustdoc shims
Date: Fri, 13 Nov 2026 15:44:05 +0000
Message-ID: <587732.patch.912aaf295c15@nixpkgs.nixlore.dev>
In-Reply-To: <587732@nixpkgs.nixlore.dev>
References: <587732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587732/commits/912aaf295c150ac73cc336a510d4e2fabfe0864f
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 32be73154a5a..90b8dfc7264a 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = lib.optionalString stdenv.hostPlatform.isUnix ''
     mkdir -p "$shims/bin"
-    for name in cc c++ gcc g++ clang clang++; do
+    for name in cc c++ gcc g++ clang clang++ cargo rustdoc; do
       ln -s "$out/bin/kache" "$shims/bin/$name"
     done
     # Let another kache on PATH recognize and skip this shim directory.
