From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] foks-server: convert to an alias
Date: Mon, 15 Jun 2026 06:22:00 +0000
Message-ID: <531897.patch.f35179843a3a@nixpkgs.nixlore.dev>
In-Reply-To: <531897@nixpkgs.nixlore.dev>
References: <531897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531897/commits/f35179843a3afd5f535810a1970ba85d54b5444f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

foks: add versionCheckHook

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/fo/foks-server/package.nix | 24 -------------------
 pkgs/by-name/fo/foks/package.nix        | 32 ++++++++++++++++++-------
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 26 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/fo/foks-server/package.nix

diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
deleted file mode 100644
index 2834f572ba2f..000000000000
--- a/pkgs/by-name/fo/foks-server/package.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  foks,
-}:
-foks.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    pname = "${foks.pname}-server";
-    subPackages = [ "server/foks-server" ];
-
-    postPatch = ''
-      cd ./server/web/templates
-      templ generate
-      cd -
-    '';
-
-    postInstall = ''
-      ln -s $out/bin/{foks-server,git-remote-foks}
-    '';
-
-    nativeBuildInputs = (prevAttrs.nativeBuildInputs or [ ]) ++ [
-      foks.passthru.templ
-      foks
-    ];
-  }
-)
diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
index 321041e9e657..e0da01bc3184 100644
--- a/pkgs/by-name/fo/foks/package.nix
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -2,17 +2,27 @@
   lib,
   stdenv,
   buildGoModule,
+  buildPackages,
   fetchFromGitHub,
+  versionCheckHook,
 
   pcsclite,
   pkg-config,
-  templ,
+  foks, # self
+
+  server ? false,
 }:
+let
+  client = !server;
+  pname = if server then "foks-server" else "foks";
+  subPackages = if server then [ "server/foks-server" ] else [ "client/foks" ];
+in
 buildGoModule (finalAttrs: {
-  pname = "foks";
+  inherit pname;
   version = "0.1.7";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "foks-proj";
@@ -25,24 +35,29 @@ buildGoModule (finalAttrs: {
 
   postPatch = ''
     cd ./server/web/templates
-    ${finalAttrs.passthru.templ}/bin/templ generate
+    templ generate
     cd -
   '';
 
-  subPackages = [ "client/foks" ];
+  inherit subPackages;
   excludedPackages = [ "server" ];
 
-  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pcsclite ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pcsclite ];
   nativeBuildInputs = [
     pkg-config
+    finalAttrs.passthru.templ
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString client ''
     ln -s $out/bin/{foks,git-remote-foks}
   '';
 
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
-    templ = templ.overrideAttrs (old: {
+    templ = buildPackages.templ.overrideAttrs (old: {
       pname = "templ-foks";
       version = "0.3.833";
       src = old.src.override {
@@ -50,6 +65,7 @@ buildGoModule (finalAttrs: {
       };
       vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
     });
+    server = foks.override { server = true; };
   };
 
   meta = {
@@ -59,6 +75,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/foks-proj/go-foks/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ poptart ];
-    mainProgram = "foks";
+    mainProgram = pname;
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8eb6f69b6a3c..9cb689540262 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9627,6 +9627,8 @@ with pkgs;
 
   rstudio-server = rstudio.override { server = true; };
 
+  foks-server = foks.server;
+
   inherit (callPackages ../applications/radio/rtl-sdr { })
     rtl-sdr-librtlsdr
     rtl-sdr-osmocom
