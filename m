From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] zoom: enable `parallelBuilding` and `__structuredAttrs`
Date: Sat, 23 May 2026 23:00:49 +0000
Message-ID: <523480.patch.f31f0d2fe2b6@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/f31f0d2fe2b6828386dfb8019c21743cbd009ae2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index a3c85db2ded2..55a78816a884 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxrender
   ];
 
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
   env.NIX_CFLAGS_COMPILE = "-I${freetype}/include/freetype2 -fgnu89-inline";
 
   meta = {
