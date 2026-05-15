From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crimson, raleway, geist-font: use installFonts hook
Date: Fri, 15 May 2026 23:10:05 +0000
Message-ID: <519116.r4301907481@nixpkgs.nixlore.dev>
In-Reply-To: <519116@nixpkgs.nixlore.dev>
References: <519116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519116#pullrequestreview-4301907481
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add the required
```
outputs = [
  "out"
  "webfont"
];
```

```patch

diff --git a/pkgs/by-name/cr/crimson/package.nix b/pkgs/by-name/cr/crimson/package.nix
index 309616840089..4d4c4957ef88 100644
--- a/pkgs/by-name/cr/crimson/package.nix
+++ b/pkgs/by-name/cr/crimson/package.nix
@@ -16,6 +16,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-Wp9L77q93TRmrAr0P4iH9gm0tqFY0X/xSsuFcd19aAE=";
   };
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   nativeBuildInputs = [ installFonts ];
 
   postInstall = ''
diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
index 8cca96d7869a..9bcbdf051735 100644
--- a/pkgs/by-name/ge/geist-font/package.nix
+++ b/pkgs/by-name/ge/geist-font/package.nix
@@ -18,6 +18,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   nativeBuildInputs = [ installFonts ];
 
   meta = {
diff --git a/pkgs/by-name/ra/raleway/package.nix b/pkgs/by-name/ra/raleway/package.nix
index 4c1899a987f7..89b372783ba5 100644
--- a/pkgs/by-name/ra/raleway/package.nix
+++ b/pkgs/by-name/ra/raleway/package.nix
@@ -14,6 +14,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-itNHIMoRjiaqYAJoDNetkCquv47VAfel8MAzwsd//Ww=";
   };
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   nativeBuildInputs = [ installFonts ];
 
   meta = {
```
