From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] foks: dedup foks, foks-server derivations
Date: Mon, 15 Jun 2026 07:20:17 +0000
Message-ID: <531912.patch.a54ba3ae834e@nixpkgs.nixlore.dev>
In-Reply-To: <531912@nixpkgs.nixlore.dev>
References: <531912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531912/commits/a54ba3ae834e2c4c107aaae609bed2cec0239f04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be 0 rebuilds for this commit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit d08b48f9d0dd39b1cc174a51818b87ba23878a14)
---
 pkgs/by-name/fo/foks-server/package.nix | 75 ++++++-------------------
 pkgs/by-name/fo/foks/package.nix        | 36 ++++++------
 2 files changed, 37 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
index 5cffeb4a7033..2834f572ba2f 100644
--- a/pkgs/by-name/fo/foks-server/package.nix
+++ b/pkgs/by-name/fo/foks-server/package.nix
@@ -1,63 +1,24 @@
 {
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
   foks,
-  pcsclite,
-  pkg-config,
-  stdenv,
-  buildPackages,
 }:
-let
-  templFoks = buildPackages.templ.overrideAttrs (old: {
-    pname = "templ-foks";
-    version = "0.3.833";
-    src = old.src.override {
-      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
-    };
-    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
-  });
-in
-buildGoModule (finalAttrs: {
-  pname = "foks-server";
-  version = "0.1.7";
+foks.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "${foks.pname}-server";
+    subPackages = [ "server/foks-server" ];
 
-  src = fetchFromGitHub {
-    owner = "foks-proj";
-    repo = "go-foks";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-UZ4BZ2/S44hnG+uLHtWR/qqQtr6tbbQbQOgIrN4ciT0=";
-  };
+    postPatch = ''
+      cd ./server/web/templates
+      templ generate
+      cd -
+    '';
 
-  vendorHash = "sha256-+ysHa5KNhoxtoXPgOWC9ZDJKYqF+84s7oyxRib2S6a8=";
+    postInstall = ''
+      ln -s $out/bin/{foks-server,git-remote-foks}
+    '';
 
-  postPatch = ''
-    cd ./server/web/templates
-    templ generate
-    cd -
-  '';
-  postInstall = ''
-    ln -s $out/bin/{foks-server,git-remote-foks}
-  '';
-
-  subPackages = [ "server/foks-server" ];
-  excludedPackages = [ "server" ];
-
-  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pcsclite ];
-  nativeBuildInputs = [
-    pkg-config
-    templFoks
-    foks
-  ];
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Federated key management and distribution system";
-    homepage = "https://foks.pub";
-    downloadPage = "https://github.com/foks-proj/go-foks";
-    changelog = "https://github.com/foks-proj/go-foks/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ poptart ];
-    mainProgram = "foks";
-  };
-})
+    nativeBuildInputs = (prevAttrs.nativeBuildInputs or [ ]) ++ [
+      foks.passthru.templ
+      foks
+    ];
+  }
+)
diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
index caf6f5d99cf7..321041e9e657 100644
--- a/pkgs/by-name/fo/foks/package.nix
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -1,27 +1,19 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+
   pcsclite,
   pkg-config,
-  stdenv,
   templ,
-  buildPackages,
 }:
-let
-  templFoks = buildPackages.templ.overrideAttrs (old: {
-    pname = "templ-foks";
-    version = "0.3.833";
-    src = old.src.override {
-      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
-    };
-    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
-  });
-in
 buildGoModule (finalAttrs: {
   pname = "foks";
   version = "0.1.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "foks-proj";
     repo = "go-foks";
@@ -33,12 +25,9 @@ buildGoModule (finalAttrs: {
 
   postPatch = ''
     cd ./server/web/templates
-    ${templFoks}/bin/templ generate
+    ${finalAttrs.passthru.templ}/bin/templ generate
     cd -
   '';
-  postInstall = ''
-    ln -s $out/bin/{foks,git-remote-foks}
-  '';
 
   subPackages = [ "client/foks" ];
   excludedPackages = [ "server" ];
@@ -48,7 +37,20 @@ buildGoModule (finalAttrs: {
     pkg-config
   ];
 
-  __structuredAttrs = true;
+  postInstall = ''
+    ln -s $out/bin/{foks,git-remote-foks}
+  '';
+
+  passthru = {
+    templ = templ.overrideAttrs (old: {
+      pname = "templ-foks";
+      version = "0.3.833";
+      src = old.src.override {
+        hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
+      };
+      vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
+    });
+  };
 
   meta = {
     description = "Federated key management and distribution system";
