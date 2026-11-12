From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite2: enable strictDeps, enable structuredAttrs, use --replace-fail
Date: Thu, 12 Nov 2026 19:17:34 +0000
Message-ID: <587322.patch.725ea003a6bc@nixpkgs.nixlore.dev>
In-Reply-To: <587322@nixpkgs.nixlore.dev>
References: <587322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587322/commits/725ea003a6bc83aab1a3725133499655a42ef162
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/silgraphite/graphite2.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/silgraphite/graphite2.nix b/pkgs/development/libraries/silgraphite/graphite2.nix
index 40ae39918d8c..929dec5e358e 100644
--- a/pkgs/development/libraries/silgraphite/graphite2.nix
+++ b/pkgs/development/libraries/silgraphite/graphite2.nix
@@ -41,16 +41,18 @@ stdenv.mkDerivation (finalAttrs: {
     }
   );
 
+  strictDeps = true;
+
   patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./macosx.patch ];
   postPatch = ''
     # disable broken 'nametabletest' test, fails on gcc-13:
     #   https://github.com/silnrsi/graphite/pull/74
     substituteInPlace tests/CMakeLists.txt \
-      --replace 'add_subdirectory(nametabletest)' '#add_subdirectory(nametabletest)'
+      --replace-fail 'add_subdirectory(nametabletest)' '#add_subdirectory(nametabletest)'
 
     # support cross-compilation by using target readelf binary:
     substituteInPlace Graphite.cmake \
-      --replace 'readelf' "${stdenv.cc.targetPrefix}readelf"
+      --replace-fail 'readelf' "${stdenv.cc.targetPrefix}readelf"
 
     # headers are located in the dev output:
     substituteInPlace CMakeLists.txt \
@@ -75,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Advanced font engine";
     homepage = "https://graphite.sil.org/";
