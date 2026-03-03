From: "hogcycle" <nate@gysli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-rich-presence-plex: 2.16.0 -> 3.0.0
Date: Tue, 03 Mar 2026 18:38:21 +0000
Message-ID: <496293.patch.d1a11b54cc16@nixpkgs.nixlore.dev>
In-Reply-To: <496293@nixpkgs.nixlore.dev>
References: <496293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496293/commits/d1a11b54cc161c12a7d553f82e1b46bca52700a5
X-GitHub-Login: ngysling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/discord-rich-presence-plex/package.nix | 78 +++++++++----------
 1 file changed, 36 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
index 7ee4a6204309..494fa4a2d3be 100644
--- a/pkgs/by-name/di/discord-rich-presence-plex/package.nix
+++ b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
@@ -1,62 +1,56 @@
 {
   lib,
-  python3Packages,
-  python3,
   fetchFromGitHub,
-  makeWrapper,
+  buildGo126Module,
+  buildNpmPackage,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  version = "3.0.0";
+
   pname = "discord-rich-presence-plex";
-  version = "2.16.0";
-  pyproject = false;
+
   src = fetchFromGitHub {
     owner = "phin05";
     repo = "discord-rich-presence-plex";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-e1r0w72IOEY5XsjANkAHbfPYEf1B8n6KYVLMWFSLs0g=";
+    rev = "v${version}";
+    hash = "sha256-RvsS47059YdxKSo6sy+zglY1YxzyJmZTmo/DIKX1xqU=";
   };
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-  dontBuild = true;
-  dontUseSetuptoolsBuild = true;
-  dontUseSetuptoolsCheck = true;
+  webAssets = buildNpmPackage {
+    pname = "${pname}-web";
+    inherit version src;
+    sourceRoot = "${src.name}/web";
+    npmDepsHash = "sha256-7cp4LeXUAiIHGvLfwsIWpdqjUzemlCKVCsBZxTnPlDk=";
+    installPhase = ''
+      cp -r dist $out
+    '';
+  };
+in
+buildGo126Module {
+  inherit version src pname;
+  subPackages = [ "server/main" ];
+  env.GOEXPERIMENT = "jsonv2";
+  vendorHash = "sha256-B1XHMqyih3eBlRsU6s5HcGv9WY8OcXj2yGwB2jpP9HI=";
+  preBuild = ''
+    mkdir -p web/dist
+    cp -r ${webAssets}/* web/dist/
+  '';
 
-  dependencies = with python3Packages; [
-    requests
-    pillow
-    plexapi
-    pyyaml
-    websocket-client
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/discord-rich-presence-plex
-    cp -r * $out/lib/discord-rich-presence-plex/
-
-    mkdir -p $out/bin
-    makeWrapper ${lib.getExe python3} \
-      $out/bin/discord-rich-presence-plex \
-      --add-flags "$out/lib/discord-rich-presence-plex/main.py" \
-      --prefix PYTHONPATH : "$out/lib/discord-rich-presence-plex:$PYTHONPATH" \
-      --set DRPP_NO_PIP_INSTALL "true"
-
-    runHook postInstall
+  postInstall = ''
+    mv $out/bin/main $out/bin/drpp
   '';
-
-  # No tests
-  doCheck = false;
-
   meta = {
     homepage = "https://github.com/phin05/discord-rich-presence-plex";
-    changelog = "https://github.com/phin05/discord-rich-presence-plex/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
     description = "Displays your Plex status on Discord using Rich Presence";
-    maintainers = with lib.maintainers; [ hogcycle ];
+    license = lib.licenses.gpl3Only;
     mainProgram = "discord-rich-presence-plex";
+    maintainers = with lib.maintainers; [ hogcycle ];
   };
-})
+}
