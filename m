From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zotero: use node 24
Date: Mon, 02 Nov 2026 09:47:40 +0000
Message-ID: <582165.patch.37eed722906c@nixpkgs.nixlore.dev>
In-Reply-To: <582165@nixpkgs.nixlore.dev>
References: <582165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582165/commits/37eed722906ce6bf50d154005098d68bb3379bed
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 7ee24d84df34..9cfa875b7daf 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -6,7 +6,7 @@
   buildNpmPackage,
   darwin,
   callPackage,
-  nodejs_22,
+  nodejs_24,
   perl,
   python3,
   zip,
@@ -30,8 +30,7 @@
   zotero,
 }:
 let
-  # note-editor needs nodejs 22. Any newer version fails to build zotero's fork of @benrbray/prosemirror-math during npm install.
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
 
   firefox = callPackage ./firefox-esr-140-bin.nix { };
 
@@ -154,12 +153,35 @@ let
     '';
   };
 
+  prosemirror-math = buildNpmPackage {
+    pname = "zotero-prosemirror-math";
+    version = "1.0.0-unstable-31bb011";
+    src = fetchFromGitHub {
+      owner = "zotero";
+      repo = "prosemirror-math";
+      rev = "31bb011ed2537b63d3978cb227e60d9debb97e12";
+      hash = "sha256-aSHfY0G3jnC37YV1F63g1ofYxceym91prTfEsIUXSXY=";
+    };
+    inherit nodejs;
+    npmDepsHash = "sha256-RrqaSsm8l4T5avyMxN0N7kH78wMspvBDF7Lu2f3R7Tg=";
+    npmBuildScript = "build:lib";
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist $out/
+      runHook postInstall
+    '';
+  };
+
   note-editor = buildNpmPackage {
     pname = "zotero-note-editor";
     inherit version nodejs;
     src = "${src}/note-editor";
     npmDepsHash = "sha256-3KSSm8oCNOIDN/ZHhDbx7+cF20qtjtZwpnCOOWe3WQc=";
     makeCacheWritable = true;
+    preBuild = ''
+      cp -r ${prosemirror-math}/dist node_modules/@benrbray/prosemirror-math/
+    '';
     patches = [ ./pdf-reader-locales.patch ];
     postPatch = ''
       mkdir -p locales/en-US/
