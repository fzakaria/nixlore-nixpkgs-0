From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ragel*: enable strictDeps, structuredAttrs, fix manual builds, convert to sri hash
Date: Fri, 04 Dec 2026 18:33:17 +0000
Message-ID: <597600.patch.e786882edc1a@nixpkgs.nixlore.dev>
In-Reply-To: <597600@nixpkgs.nixlore.dev>
References: <597600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597600/commits/e786882edc1acc0c729da175edce029825877890
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/ragel/default.nix           | 88 ++++++++++++-------
 1 file changed, 56 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index a07a40097b9d..420e9d820304 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -4,7 +4,8 @@
   fetchurl,
   fig2dev,
   texliveSmall,
-  ghostscript,
+  asciidoc,
+  imagemagick,
   colm,
   build-manual ? false,
 }:
@@ -13,59 +14,82 @@ let
   generic =
     {
       version,
-      sha256,
+      hash,
       broken ? false,
       license,
     }:
-    stdenv.mkDerivation rec {
-      pname = "ragel";
-      inherit version;
+    stdenv.mkDerivation (
+      finalAttrs:
+      let
+        build-manual-v6 = build-manual && lib.versions.major finalAttrs.version == "6";
+        build-manual-v7 = build-manual && lib.versions.major finalAttrs.version == "7";
+      in
+      {
+        pname = "ragel";
+        inherit version;
 
-      src = fetchurl {
-        url = "https://www.colm.net/files/ragel/${pname}-${version}.tar.gz";
-        inherit sha256;
-      };
+        src = fetchurl {
+          url = "https://www.colm.net/files/ragel/ragel-${finalAttrs.version}.tar.gz";
+          inherit hash;
+        };
 
-      buildInputs = lib.optionals build-manual [
-        fig2dev
-        ghostscript
-        texliveSmall
-      ];
+        nativeBuildInputs =
+          lib.optionals build-manual [
+            fig2dev
+          ]
+          ++ lib.optionals build-manual-v6 [
+            (texliveSmall.withPackages (ps: [ ps.comment ]))
+          ]
+          ++ lib.optionals build-manual-v7 [
+            texliveSmall
+            asciidoc
+            imagemagick
+          ];
 
-      preConfigure = lib.optionalString build-manual ''
-        sed -i "s/build_manual=no/build_manual=yes/g" DIST
-      '';
+        preBuild = lib.optionalString build-manual-v6 ''
+          export HOME=$(mktemp -d)
+        '';
 
-      configureFlags = [ "--with-colm=${colm}" ];
+        strictDeps = true;
 
-      env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu++98";
+        configureFlags = [
+          "--with-colm=${colm}" # only handled by v7
+        ]
+        ++ lib.optionals build-manual [
+          "--enable-manual"
+        ];
 
-      doCheck = true;
+        env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu++98";
 
-      enableParallelBuilding = true;
+        doCheck = true;
 
-      meta = {
-        homepage = "https://www.colm.net/open-source/ragel/";
-        description = "State machine compiler";
-        mainProgram = "ragel";
-        inherit broken license;
-        platforms = lib.platforms.unix;
-        maintainers = with lib.maintainers; [ pSub ];
-      };
-    };
+        enableParallelBuilding = true;
+
+        __structuredAttrs = true;
+
+        meta = {
+          homepage = "https://www.colm.net/open-source/ragel/";
+          description = "State machine compiler";
+          mainProgram = "ragel";
+          inherit broken license;
+          platforms = lib.platforms.unix;
+          maintainers = with lib.maintainers; [ pSub ];
+        };
+      }
+    );
 
 in
 
 {
   ragelStable = generic {
     version = "6.10";
-    sha256 = "0gvcsl62gh6sg73nwaxav4a5ja23zcnyxncdcdnqa2yjcpdnw5az";
+    hash = "sha256-XxVu22XSC4VtY43Z7i37QyhZFNmqK27HedrAJwzVbD8=";
     license = lib.licenses.gpl2;
   };
 
   ragelDev = generic {
     version = "7.0.0.12";
-    sha256 = "0x3si355lv6q051lgpg8bpclpiq5brpri5lv3p8kk2qhzfbyz69r";
+    hash = "sha256-OZnvl/sQiznRHZuWmG9eBcdL2V3o3UdDAdhsWsqIenQ=";
     license = lib.licenses.mit;
     broken = stdenv.hostPlatform.isDarwin;
   };
