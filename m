From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v2raya: 2.2.7.5 -> 2.4.25
Date: Tue, 18 Aug 2026 08:54:35 +0000
Message-ID: <553840.patch.e3c88c6457b5@nixpkgs.nixlore.dev>
In-Reply-To: <553840@nixpkgs.nixlore.dev>
References: <553840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553840/commits/e3c88c6457b51b0969193a9a0ba331629c32a98f
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI GPT-5.6-sol-fast)
Assisted-by: OpenCode (OpenAI GPT-6 Astra Fast)
---
 pkgs/by-name/v2/v2raya/package.nix | 40 +++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/v2/v2raya/package.nix b/pkgs/by-name/v2/v2raya/package.nix
index facfd2dff1c1..d2d5d5878cee 100644
--- a/pkgs/by-name/v2/v2raya/package.nix
+++ b/pkgs/by-name/v2/v2raya/package.nix
@@ -18,13 +18,13 @@
 }:
 let
   pname = "v2raya";
-  version = "2.2.7.5";
+  version = "2.4.25";
 
   src = fetchFromGitHub {
     owner = "v2rayA";
     repo = "v2rayA";
     tag = "v${version}";
-    hash = "sha256-aa/Eb+fZQ1hwm6H7wb7mr0b4tCu12Mhy14OXNjZUJ0Y=";
+    hash = "sha256-n/traD1xAFBnhaff5Cu+dKIHvYvPB++gONBEXm9MoqY=";
     postFetch = "sed -i -e 's/npmmirror/yarnpkg/g' $out/gui/yarn.lock";
   };
 
@@ -35,7 +35,7 @@ let
 
     offlineCache = fetchYarnDeps {
       yarnLock = "${src}/gui/yarn.lock";
-      hash = "sha256-g+hI9n+nfXAcuEpjvDDaHg/DfjtNusOaw3S6kC1QDn4=";
+      hash = "sha256-cKmRKBaUpSeEJJ9GtaSjF+S74dSHt4lUwIYmTl1uPNw=";
     };
 
     env.OUTPUT_DIR = placeholder "out";
@@ -55,13 +55,34 @@ let
     ];
   };
 
+  core = buildGoModule {
+    pname = "v2raya-core";
+    inherit version src;
+
+    sourceRoot = "${src.name}/core";
+
+    vendorHash = "sha256-p7KKcpFw+NcPZulm9AE/0eZXoC0g2Dsb+4VpbujHnHU=";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${version}"
+    ];
+
+    subPackages = [ "./main" ];
+
+    postInstall = ''
+      mv $out/bin/main $out/bin/v2raya_core
+    '';
+  };
+
 in
 buildGoModule {
   inherit pname version src;
 
   sourceRoot = "${src.name}/service";
 
-  vendorHash = "sha256-uiURsB1V4IB77YKLu5gdaqw9Fuja6fC5adWYDE3OE+Q=";
+  vendorHash = "sha256-SmD73GK+BjN3fa++Vki2HklY5MwiMnv5cCrUoT9y6XY=";
 
   ldflags = [
     "-s"
@@ -84,14 +105,21 @@ buildGoModule {
       --replace-fail 'Icon=/usr/share/icons/hicolor/512x512/apps/v2raya.png' 'Icon=v2raya'
 
     wrapProgram $out/bin/v2rayA \
-      --prefix PATH ":" "${lib.makeBinPath [ v2ray ]}" \
+      --prefix PATH ":" "${
+        lib.makeBinPath [
+          core
+          v2ray
+        ]
+      }" \
       --prefix XDG_DATA_DIRS ":" ${assetsDir}/share
   '';
 
   passthru = {
-    inherit web;
+    inherit core web;
     updateScript = nix-update-script {
       extraArgs = [
+        "--subpackage"
+        "core"
         "--subpackage"
         "web"
       ];
