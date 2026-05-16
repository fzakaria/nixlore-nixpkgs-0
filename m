From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unigine-superposition: remove dependency on mailspring
Date: Sat, 16 May 2026 23:58:06 +0000
Message-ID: <521129.patch.772f3230d276@nixpkgs.nixlore.dev>
In-Reply-To: <521129@nixpkgs.nixlore.dev>
References: <521129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521129/commits/772f3230d276af1c87a809c5cf06e6b49c8d8d17
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unigine-superposition/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unigine-superposition/package.nix b/pkgs/by-name/un/unigine-superposition/package.nix
index 1d07d10fbd26..3744963f12aa 100644
--- a/pkgs/by-name/un/unigine-superposition/package.nix
+++ b/pkgs/by-name/un/unigine-superposition/package.nix
@@ -14,7 +14,7 @@
   libglvnd,
   libxext,
   libxrandr,
-  mailspring,
+  openssl,
   libx11,
   libice,
   libxrender,
@@ -59,16 +59,17 @@ let
       libglvnd
       libxext
       libxrandr
-      mailspring
       libx11
       libice
       libxrender
+      openssl
     ];
 
     installPhase = ''
       bash $src --target $name --noexec
       mkdir -p $out/bin $out/lib/unigine/superposition/
       cp -r $name/* $out/lib/unigine/superposition/
+      ln -s ${lib.getLib openssl}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
       echo "exec $out/lib/unigine/superposition/Superposition" >> $out/bin/superposition
       chmod +x $out/bin/superposition
        wrapProgram $out/lib/unigine/superposition/Superposition \
@@ -116,11 +117,11 @@ buildFHSEnv {
     libglvnd
     libxext
     libxrandr
-    mailspring
     libx11
     libice
     libxrender
     openal
+    openssl
   ];
   runScript = "superposition";
 
