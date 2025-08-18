From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-f: cleanup
Date: Mon, 18 Aug 2025 08:20:00 +0000
Message-ID: <434673.patch.6caf19dc2f7e@nixpkgs.nixlore.dev>
In-Reply-To: <434673@nixpkgs.nixlore.dev>
References: <434673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434673/commits/6caf19dc2f7ed0550cf9789b636b1d5c39b4a553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `propagatedUserEnvPkgs`
- Add `nix-update-script`
- `finalAttrs` pattern
---
 pkgs/by-name/gh/gh-f/package.nix | 55 ++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/gh/gh-f/package.nix b/pkgs/by-name/gh/gh-f/package.nix
index c1b6c4329f6e..22ca4fa5a6de 100644
--- a/pkgs/by-name/gh/gh-f/package.nix
+++ b/pkgs/by-name/gh/gh-f/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
-  makeWrapper,
+  makeBinaryWrapper,
   gh,
   fzf,
   coreutils,
@@ -10,48 +10,55 @@
   gnused,
   withBat ? false,
   bat,
+  nix-update-script,
 }:
-let
-  binPath = lib.makeBinPath (
-    [
-      gh
-      fzf
-      coreutils
-      gawk
-      gnused
-    ]
-    ++ lib.optional withBat bat
-  );
-in
-stdenvNoCC.mkDerivation rec {
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gh-f";
   version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "gennaro-tedesco";
     repo = "gh-f";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Jf7sDn/iRB/Lwz21fGLRduvt9/9cs5FFMhazULgj1ik=";
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  propagatedUserEnvPkgs = [
+    gh
+    fzf
+    coreutils
+    gawk
+    gnused
+  ]
+  ++ lib.optional withBat bat;
 
   installPhase = ''
+    runHook preInstall
+
     install -D -m755 "gh-f" "$out/bin/gh-f"
+
+    runHook postInstall
   '';
 
   postFixup = ''
-    wrapProgram "$out/bin/gh-f" --prefix PATH : "${binPath}"
+    wrapProgram "$out/bin/gh-f" \
+      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://github.com/gennaro-tedesco/gh-f";
     description = "GitHub CLI ultimate FZF extension";
-    maintainers = with maintainers; [ loicreynier ];
-    license = licenses.unlicense;
+    license = lib.licenses.unlicense;
     mainProgram = "gh-f";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      loicreynier
+      yiyu
+    ];
   };
-}
+})
