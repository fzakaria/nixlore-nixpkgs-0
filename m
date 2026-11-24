From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimmory: 3.5.0 -> 3.5.1
Date: Tue, 24 Nov 2026 03:19:50 +0000
Message-ID: <592403.patch.ed87a7b1b3f4@nixpkgs.nixlore.dev>
In-Reply-To: <592403@nixpkgs.nixlore.dev>
References: <592403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592403/commits/ed87a7b1b3f4c9509e34bd09ff62a45962e2e78e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grimmory-tools/grimmory/releases/tag/v3.5.1
---
 pkgs/by-name/gr/grimmory/frontend.nix | 2 +-
 pkgs/by-name/gr/grimmory/package.nix  | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grimmory/frontend.nix b/pkgs/by-name/gr/grimmory/frontend.nix
index 7e9c8e0c6a2b..f5cd96353a5b 100644
--- a/pkgs/by-name/gr/grimmory/frontend.nix
+++ b/pkgs/by-name/gr/grimmory/frontend.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-wOldjA3z+KknkGjLJKz4J0ddWnP3DN/x6jSVuKgI35I=";
+    hash = "sha256-a8uiK/tkzPUPHycjVZ6UVAozfBGDz5o2ipYpG3TmR1o=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index ebb190baf6c1..4be2ae80e99d 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -17,12 +17,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "grimmory";
-  version = "3.5.0";
+  version = "3.5.1";
   src = fetchFromGitHub {
     owner = "grimmory-tools";
     repo = "grimmory";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j9VXtqWLc13qVn89T1OmLQcAlhTP4w8AmOZINqhtNa4=";
+    hash = "sha256-vyANDumLIeEPPwlj7gE9qnFvTc0snBUElZ7N8eyQBE4=";
   };
 
   patches = [
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set APP_REVISION ${finalAttrs.env.APP_REVISION} \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
       --add-flags "-Djava.library.path=${lib.makeLibraryPath finalAttrs.buildInputs}" \
-      --add-flags "--enable-native-access=ALL-UNNAMED --enable-preview -jar $out/share/grimmory/grimmory.jar"
+      --add-flags "--enable-native-access=ALL-UNNAMED --enable-preview -XX:-UseBASE64Intrinsics -jar $out/share/grimmory/grimmory.jar"
   '';
 
   passthru.updateScript = writeShellScript "update-grimmory" ''
@@ -100,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Grimmory is a self-hosted library for your ebooks, comics and audiobooks.";
     homepage = "https://grimmory.org";
+    changelog = "https://github.com/grimmory-tools/grimmory/releases/tag/v${finalAttrs.version}";
     mainProgram = "grimmory";
     maintainers = [ lib.maintainers.kraftnix ];
     license = lib.licenses.agpl3Only;
