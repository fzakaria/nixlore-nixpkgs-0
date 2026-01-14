From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrocket: 23.09 -> 24.12
Date: Wed, 14 Jan 2026 17:16:13 +0000
Message-ID: <480094.patch.a096fa133dd8@nixpkgs.nixlore.dev>
In-Reply-To: <480094@nixpkgs.nixlore.dev>
References: <480094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480094/commits/a096fa133dd84e31606589d7c3541189c730d758
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrocket/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
index 0d888e0490c9..ebbe79ec31b8 100644
--- a/pkgs/by-name/op/openrocket/package.nix
+++ b/pkgs/by-name/op/openrocket/package.nix
@@ -6,21 +6,22 @@
   jdk17,
   makeWrapper,
   stripJavaArchivesHook,
+  nix-update-script,
 }:
 
 let
-  jdk = jdk17; # Only java 17 is supported as of 23.09
+  jdk = jdk17;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openrocket";
-  version = "23.09";
+  version = "24.12";
 
   src = fetchFromGitHub {
     owner = "openrocket";
     repo = "openrocket";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-Dg/v72N9cDG9Ko5JIcZxGxh+ClRDgf5Jq5DvQyCiYOs=";
     fetchSubmodules = true;
+    hash = "sha256-Vb1NkhEkMvotyGzswq3Lq0RbG1rTmtfzRD+MHbsYFWM=";
   };
 
   nativeBuildInputs = [
@@ -52,12 +53,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 snap/gui/openrocket.png -t $out/share/icons/hicolor/256x256/apps
     install -Dm644 swing/build/jar/OpenRocket.jar -t $out/share/openrocket
 
-    makeWrapper ${jdk}/bin/java $out/bin/openrocket \
-        --add-flags "-jar $out/share/openrocket/OpenRocket.jar"
+    makeWrapper ${lib.getExe jdk} $out/bin/openrocket \
+      --add-flags "-jar $out/share/openrocket/OpenRocket.jar"
 
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^release-(.*)$"
+    ];
+  };
+
   meta = {
     changelog = "https://github.com/openrocket/openrocket/releases/tag/${finalAttrs.src.rev}";
     description = "Model-rocketry aerodynamics and trajectory simulation software";
