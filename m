From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] libaom: fixup outputs in *.cmake
Date: Mon, 28 Sep 2026 12:53:07 +0000
Message-ID: <567863.patch.99db7938f54a@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/99db7938f54a64d95ce56a885082c507486db31c
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now libheif builds for me with this atop nixpkgs master.
---
 pkgs/by-name/li/libaom/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 6af569faf2b2..c8cf959b9bf0 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -87,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     moveToOutput lib/libaom.a "$static"
+    substituteInPlace "$dev"/lib/cmake/*/*.cmake \
+      --replace-quiet "$out/lib/libaom.a" "$static/lib/libaom.a" \
+      --replace-quiet "$"'{_IMPORT_PREFIX}/include' "$dev/include"
   ''
   + lib.optionalString stdenv.hostPlatform.isStatic ''
     ln -s $static $out
