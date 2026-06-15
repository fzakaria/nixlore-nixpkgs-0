From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pod2mdoc: modernize
Date: Mon, 15 Jun 2026 23:52:29 +0000
Message-ID: <532131.patch.5144ab1b8119@nixpkgs.nixlore.dev>
In-Reply-To: <532131@nixpkgs.nixlore.dev>
References: <532131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532131/commits/5144ab1b8119fc19a40b467da05083d6b8f1ae8b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pod2mdoc/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/pod2mdoc/package.nix b/pkgs/by-name/po/pod2mdoc/package.nix
index 577e7b8735fa..d6dd42f50f91 100644
--- a/pkgs/by-name/po/pod2mdoc/package.nix
+++ b/pkgs/by-name/po/pod2mdoc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,18 +19,25 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace-fail "-DHAVE_OHASH=1" "-DHAVE_OHASH=0"
   '';
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1
-    install -m 0755 pod2mdoc $out/bin
-    install -m 0444 pod2mdoc.1 $out/share/man/man1
+    runHook preInstall
+    installBin pod2mdoc
+    installManPage pod2mdoc.1
+    runHook postInstall
   '';
 
-  enableParallelBuild = true;
+  enableParallelBuilding = true;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   meta = {
     homepage = "https://mandoc.bsd.lv/pod2mdoc/";
     description = "Converter from POD into mdoc";
+    changelog = "https://mandoc.bsd.lv/pod2mdoc/ChangeLog";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ ramkromberg ];
