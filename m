From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] etlegacy-unwrapped: add more cmakeFlags
Date: Wed, 17 Sep 2025 15:03:18 +0000
Message-ID: <443766.patch.df3b69d77d40@nixpkgs.nixlore.dev>
In-Reply-To: <443766@nixpkgs.nixlore.dev>
References: <443766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443766/commits/df3b69d77d402c988bbac4ecdc71861569140dda
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired from https://cgit.freebsd.org/ports/tree/games/etlegacy/Makefile?id=4058c5c3b07e4d1d6f7f3e4ac87923200af92971
---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index e15e42c94bf5..e4e79ddfc43b 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -91,17 +91,21 @@ stdenv.mkDerivation {
     (lib.cmakeBool "BUNDLED_CJSON" false)
     (lib.cmakeBool "BUNDLED_JPEG" false)
     (lib.cmakeBool "BUNDLED_LIBS" false)
+    (lib.cmakeBool "BUNDLED_LIBS_DEFAULT" false)
     (lib.cmakeBool "BUNDLED_FREETYPE" false)
     (lib.cmakeBool "BUNDLED_OGG_VORBIS" false)
     (lib.cmakeBool "BUNDLED_OPENAL" false)
     (lib.cmakeBool "BUNDLED_PNG" false)
     (lib.cmakeBool "BUNDLED_THEORA" false)
     (lib.cmakeBool "BUNDLED_MINIZIP" false)
+    (lib.cmakeBool "CLIENT_GLVND" true)
+    (lib.cmakeBool "ENABLE_SSE" true)
     (lib.cmakeBool "INSTALL_EXTRA" false)
     (lib.cmakeBool "INSTALL_OMNIBOT" false)
     (lib.cmakeBool "INSTALL_GEOIP" false)
     (lib.cmakeBool "INSTALL_WOLFADMIN" false)
     (lib.cmakeBool "FEATURE_AUTOUPDATE" false)
+    (lib.cmakeBool "FEATURE_RENDERER2" false)
     (lib.cmakeFeature "INSTALL_DEFAULT_BASEDIR" "${placeholder "out"}/lib/etlegacy")
     (lib.cmakeFeature "INSTALL_DEFAULT_BINDIR" "${placeholder "out"}/bin")
   ];
