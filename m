From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-terminal-exec: use upstream makefile, install default config file
Date: Thu, 25 Dec 2025 21:16:44 +0000
Message-ID: <474196.patch.543d38cdf109@nixpkgs.nixlore.dev>
In-Reply-To: <474196@nixpkgs.nixlore.dev>
References: <474196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474196/commits/543d38cdf109113ade80779df0724e7a5c883484
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-terminal-exec/package.nix | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
index ceb1bebc1c03..1ced272872c1 100644
--- a/pkgs/by-name/xd/xdg-terminal-exec/package.nix
+++ b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   dash,
   scdoc,
+  makeBinaryWrapper,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xdg-terminal-exec";
@@ -16,25 +17,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-RgyXdrJEiPXOHpnUUuu7UVNC+RE36WgyXuuDgA8H1EQ=";
   };
 
-  nativeBuildInputs = [ scdoc ];
+  strictDeps = true;
 
-  buildPhase = ''
-    runHook preBuild
-    scdoc < xdg-terminal-exec.1.scd > xdg-terminal-exec.1
-    runHook postBuild
-  '';
+  nativeBuildInputs = [
+    scdoc
+    makeBinaryWrapper
+  ];
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm555 xdg-terminal-exec -t $out/bin
-    install -Dm444 xdg-terminal-exec.1 -t $out/share/man/man1
-    runHook postInstall
-  '';
+  buildInputs = [ dash ];
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
 
   dontPatchShebangs = true;
   postFixup = ''
+    # use dash posix sh implementation as recommended by upstream
     substituteInPlace $out/bin/xdg-terminal-exec \
       --replace-fail '#!/bin/sh' '#!${lib.getExe dash}'
+
+    # add default config to XDG_DATA_DIRS
+    wrapProgram $out/bin/xdg-terminal-exec \
+      --suffix XDG_DATA_DIRS : '${placeholder "out"}/share'
   '';
 
   meta = {
