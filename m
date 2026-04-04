From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-hass-agent: 11.1.2 -> 14.10.3
Date: Sat, 04 Apr 2026 20:26:22 +0000
Message-ID: <506741.patch.52d323c8ca60@nixpkgs.nixlore.dev>
In-Reply-To: <506741@nixpkgs.nixlore.dev>
References: <506741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506741/commits/52d323c8ca60463ee8ccab9ee44e5fdae7f69b04
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-hass-agent/package.nix | 98 +++++++----------------
 1 file changed, 31 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
index 6e4681c8e9e0..19319fdaddd5 100644
--- a/pkgs/by-name/go/go-hass-agent/package.nix
+++ b/pkgs/by-name/go/go-hass-agent/package.nix
@@ -2,92 +2,56 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  writeShellScriptBin,
-  installShellFiles,
-  mage,
-  pkg-config,
-  writableTmpDirAsHomeHook,
-  libglvnd,
-  libxxf86vm,
-  libxrandr,
-  libxi,
-  libxinerama,
-  libxcursor,
-  go,
+  nodejs,
+  fetchNpmDeps,
+  makeDesktopItem,
   nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "go-hass-agent";
-  version = "11.1.2";
+  version = "14.10.3";
 
   src = fetchFromGitHub {
     owner = "joshuar";
     repo = "go-hass-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ahEeZdVTL9psd+TurRxDCz7EG4AK/xW94pYImYIMsrw=";
+    hash = "sha256-7F4zxxMKNrUiKonfO7dQQuODEnFgaFRM7Rzb7n1Erys=";
   };
 
-  vendorHash = "sha256-02sWRWWadZFMaLjJV181bAioNyuN7mG0ZzrkrTdUTqU=";
+  vendorHash = "sha256-WPglpc8xqCW51LmdhGLAuB4jg96T72eRuaS61zagoNw=";
 
-  nativeBuildInputs =
-    let
-      # dont need to pull in actual git just need the build script
-      # to have this info
-      fakeGit = writeShellScriptBin "git" ''
-        if [[ $@ = "describe --tags --always --dirty" ]]; then
-            echo "v${finalAttrs.version}"
-        elif [[ $@ = "rev-parse --short HEAD" ]]; then
-            echo ""
-        elif [[ $@ = "log --date=iso8601-strict -1 --pretty=%ct" ]]; then
-            echo "0"
-        else
-            >&2 echo "Unknown command: $@"
-            exit 1
-        fi
-      '';
-    in
-    [
-      fakeGit
-      installShellFiles
-      mage
-      pkg-config
-      writableTmpDirAsHomeHook
-    ];
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-baO2S+NNgNgGjMNPrtmgaiiNTHv3vScOXQIVx1Xaxow=";
+  };
 
-  buildInputs = [
-    libglvnd
-    libxcursor
-    libxi
-    libxinerama
-    libxrandr
-    libxxf86vm
+  nativeBuildInputs = [
+    nodejs
   ];
 
-  desktopItems = [ "assets/go-hass-agent.desktop" ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    mage -d build/magefiles -w . build:full
+  postPatch = ''
+    export HOME=$TMPDIR
+    export npm_config_cache=$TMPDIR/npm-cache
 
-    runHook postBuild
+    npm ci --offline --ignore-scripts
+    npm run build:js
+    npm run build:css
   '';
 
-  checkPhase = ''
-    runHook preCheck
-
-    mage -d build/magefiles -w . tests:test
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    installBin dist/go-hass-agent-${go.GOARCH}
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/joshuar/go-hass-agent/config.AppVersion=v${finalAttrs.version}"
+  ];
 
-    runHook postInstall
-  '';
+  desktopItems = [
+    (makeDesktopItem {
+      name = "go-hass-agent";
+      exec = "go-hass-agent";
+      desktopName = "Go Hass Agent";
+      categories = [ "Utility" ];
+    })
+  ];
 
   passthru.updateScript = nix-update-script { };
 
