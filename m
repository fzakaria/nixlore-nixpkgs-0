From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Copy xalloc.h when building singular on darwin+aarch64; omalloc is disabled and xalloc.h required
Date: Sun, 12 Jul 2026 04:33:57 +0000
Message-ID: <540947.patch.6371f255c798@nixpkgs.nixlore.dev>
In-Reply-To: <540947@nixpkgs.nixlore.dev>
References: <540947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540947/commits/6371f255c7986e4b689f3794af4c20b29ab33060
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/singular/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/singular/package.nix b/pkgs/by-name/si/singular/package.nix
index 6c5afc5b4f00..6f0fc2f5cb6f 100644
--- a/pkgs/by-name/si/singular/package.nix
+++ b/pkgs/by-name/si/singular/package.nix
@@ -140,6 +140,9 @@ stdenv.mkDerivation rec {
     rm /tmp/conic.log /tmp/conic.tex /tmp/tropicalcurve*.tex || true
     make install
   ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+    install -Dm644 ${src}/omalloc/xalloc.h $out/include/omalloc/xalloc.h
+  ''
   + lib.optionalString enableDocs ''
     # Sage uses singular.info, which is not installed by default
     mkdir -p $out/share/info
