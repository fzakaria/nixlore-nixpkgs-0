From: "3x0dio" <3x0dio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stremio-linux-shell: 1.3.0 -> 1.3.1
Date: Thu, 10 Dec 2026 22:03:10 +0000
Message-ID: <600519.patch.9c0d2054531e@nixpkgs.nixlore.dev>
In-Reply-To: <600519@nixpkgs.nixlore.dev>
References: <600519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600519/commits/9c0d2054531ef425ba906aa119091035f94528c6
X-GitHub-Login: 3x0dio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.3.1

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../st/stremio-linux-shell/out-path.patch     | 14 +++++++-----
 .../st/stremio-linux-shell/package.nix        | 22 ++++++++++++++++---
 2 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/out-path.patch b/pkgs/by-name/st/stremio-linux-shell/out-path.patch
index 681509f6190b..e23c0f663cd0 100644
--- a/pkgs/by-name/st/stremio-linux-shell/out-path.patch
+++ b/pkgs/by-name/st/stremio-linux-shell/out-path.patch
@@ -1,16 +1,17 @@
 diff --git a/.cargo/config.toml b/.cargo/config.toml
-index 9d595e5..28d39ff 100644
+index bdebbac..a7e93d1 100644
 --- a/.cargo/config.toml
 +++ b/.cargo/config.toml
-@@ -1,5 +1,5 @@
- [env]
- SERVER_PATH = "data/server.js"
+@@ -2,5 +2,5 @@
+ SERVER_PATH = "target/server/server.js"
  ANV_DEBUG = "video-decode,video-encode" # Video acceleration with Vulkan for Intel
+ GSK_RENDERER = "opengl" # https://github.com/Stremio/stremio-linux-shell/pull/108
 -GSETTINGS_SCHEMA_DIR = "target/schemas"
 -GETTEXT_DIR = "target/locale"
 \ No newline at end of file
 +GSETTINGS_SCHEMA_DIR = "@out@/share/glib-2.0/schemas"
 +GETTEXT_DIR = "@out@/share/locale"
+\ No newline at end of file
 diff --git a/data/com.stremio.Stremio.service b/data/com.stremio.Stremio.service
 index 7cfb139..7491969 100644
 --- a/data/com.stremio.Stremio.service
@@ -21,13 +22,14 @@ index 7cfb139..7491969 100644
 -Exec=/app/bin/stremio --gapplication-service
 +Exec=@out@/bin/stremio --gapplication-service
 diff --git a/data/stremio.sh b/data/stremio.sh
-index 8fa5689..d034ad9 100644
+index 381a0e2..0ce5301 100644
 --- a/data/stremio.sh
 +++ b/data/stremio.sh
-@@ -10,4 +10,4 @@ if [ -f /app/etc/fonts/stremio.conf ]; then
+@@ -8,4 +8,4 @@ if [ -f /app/etc/fonts/stremio.conf ]; then
      export FONTCONFIG_FILE=/app/etc/fonts/stremio.conf
  fi
  
 -exec /app/libexec/stremio/stremio "$@"
 \ No newline at end of file
 +exec @out@/libexec/stremio/stremio "$@"
+\ No newline at end of file
diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 45a1b706f004..6f28b95b1f3a 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
   versionCheckHook,
   nix-update-script,
 
@@ -25,9 +26,17 @@
   nodejs,
 }:
 
+let
+  serverVersion = "v4.23.0";
+
+  serverJs = fetchurl {
+    url = "https://dl.strem.io/server/${serverVersion}/desktop/server.js";
+    hash = "sha256-Cmnf2sbgiEW6w8M/6Jwl8UyMKZ2PK7J0RXZJWmDcQ+g=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
-  version = "1.3.0";
+  version = "1.3.1";
 
   __structuredAttrs = true;
 
@@ -35,10 +44,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Stremio";
     repo = "stremio-linux-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+LVpDLb5hhOvwluuywQXTm9IH79+bgOAsFd/oZZsdAg=";
+    hash = "sha256-Yl1drUvBNkW8Wrqf222Mt+IX+ID56pxAmTOJLOEibXk=";
   };
 
-  cargoHash = "sha256-LA9nfAG4dROlfvjYvkyQZap5L/HVVq/Kvl/0D8NvNzI=";
+  cargoHash = "sha256-YeC1yrYQNnpIQt5iKX+Vr83BBY9Ff1TQ50AlchALqwY=";
 
   patches = [
     ./out-path.patch
@@ -47,6 +56,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace .cargo/config.toml data/com.stremio.Stremio.service data/stremio.sh \
       --subst-var out
+
+    # Since 1.3.1, server.js is downloaded by build.rs instead of being
+    # vendored. Install the pinned copy and make build.rs skip the download.
+    cp ${serverJs} data/server.js
+    mkdir -p target/server
+    cp ${serverJs} target/server/server.js
+    echo ${serverVersion} > target/server/server.version
   '';
 
   nativeBuildInputs = [
