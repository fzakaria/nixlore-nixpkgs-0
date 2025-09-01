From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-swap: init at 156, nixos/llama-swap: init module
Date: Mon, 01 Sep 2025 10:07:20 +0000
Message-ID: <431871.c3241735024@nixpkgs.nixlore.dev>
In-Reply-To: <431871@nixpkgs.nixlore.dev>
References: <431871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431871#issuecomment-3241735024
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally made my own definition with the npm package compiled separately and later in go package's build phase I just cp -r the npm package into the appropriate place before `make`ing, here's the code I've written, might help a little, although its not nixpkgs-quality and doesn't follow the newer conventions, it does work perfectly fine. I've had a few problems and I wrote a few patches to fix them, one problem was that in the newest versions for no hecking reason they decided that building x86_64 and arm64 packages in one go is a good idea, I had to remove the arm64 build, other problem was that during `make linux` build target it tries to build UI, and I had to skip that since it is already built at that point, third problem was that when building NPM package separately with sourceRoot in src's subdir, buildNpmPackage fails since it doesn't allow writing in the parent directory above the given sourceRoot, I changed `vite.config.ts` to simply output the build in the same level directory. I'm including the patches too in case any of that may help.

package.nix
```nix
{
  lib,
  buildGoModule,
  buildNpmPackage,
  fetchFromGitHub,
}: let
  pname = "llama-swap";
  version = "v154";

  src = fetchFromGitHub {
    owner = "mostlygeek";
    repo = "llama-swap";
    rev = "7acbaf471298141d6bfe8b77444300cfe0fdde33";
    hash = "sha256-0AA0DXB8MLVTPdFZ9J4H7h7TF7ZWnzQ/wf1ZfCo+Dag=";
  };

  vendorHash = "sha256-5mmciFAGe8ZEIQvXejhYN+ocJL3wOVwevIieDuokhGU=";

  ui = buildNpmPackage {
    inherit version src;
    pname = "llama-swap-ui";

    npmDepsHash = "sha256-Sbvz3oudMVf+PxOJ6s7LsDaxFwvftNc8ZW5KPpbI/cA=";

    sourceRoot = "${src.name}/ui";

    patches = [
      ./llama-swap-ui-out-dir.patch
    ];

    buildPhase = ''
      npm run build
    '';

    installPhase = ''
      mv ui_dist $out
    '';
  };

  inherit (lib) licenses platforms;
in
  buildGoModule {
    inherit
      pname
      version
      src
      vendorHash
      ;

    patches = [
      ./llama-swap-skip-ui-build.patch
      ./llama-swap-skip-linux-arm64-build.patch
    ];

    buildPhase = ''
      runHook preBuild
      make clean
      mkdir -p proxy/ui_dist
      cp -r "${ui}/." proxy/ui_dist
      make linux
      runHook postBuild
    '';

    installPhase = ''
      mkdir -p $out/bin
      cp build/llama-swap-linux-amd64 $out/bin/llama-swap
    '';

    meta = {
      description = "light weight, transparent proxy server that provides automatic model swapping to llama.cpp's server";
      homepage = "https://github.com/mostlygeek/llama-swap";
      changelog = "https://github.com/mostlygeek/llama-swap/releases/tag/${version}";
      license = licenses.mit;
      platforms = platforms.unix;
      mainProgram = "llama-swap";
    };
  }
```
llama-swap-skip-linux-arm64-build.patch
```patch
diff --git a/Makefile b/Makefile
index 8e01898..cae08b5 100644
--- a/Makefile
+++ b/Makefile
@@ -45,7 +45,6 @@ mac: ui
 linux: ui
 	@echo "Building Linux binary..."
 	GOOS=linux GOARCH=amd64 go build -ldflags="-X main.commit=${GIT_HASH} -X main.version=local_${GIT_HASH} -X main.date=${BUILD_DATE}" -o $(BUILD_DIR)/$(APP_NAME)-linux-amd64
-	GOOS=linux GOARCH=arm64 go build -ldflags="-X main.commit=${GIT_HASH} -X main.version=local_${GIT_HASH} -X main.date=${BUILD_DATE}" -o $(BUILD_DIR)/$(APP_NAME)-linux-arm64
 
 # Build Windows binary
 windows: ui
```
llama-swap-skip-ui-build.patch
```patch
diff --git a/Makefile b/Makefile
index cae08b5..bcd7d18 100644
--- a/Makefile
+++ b/Makefile
@@ -42,7 +42,7 @@ mac: ui
 	GOOS=darwin GOARCH=arm64 go build -ldflags="-X main.commit=${GIT_HASH} -X main.version=local_${GIT_HASH} -X main.date=${BUILD_DATE}" -o $(BUILD_DIR)/$(APP_NAME)-darwin-arm64
 
 # Build Linux binary
-linux: ui
+linux:
 	@echo "Building Linux binary..."
 	GOOS=linux GOARCH=amd64 go build -ldflags="-X main.commit=${GIT_HASH} -X main.version=local_${GIT_HASH} -X main.date=${BUILD_DATE}" -o $(BUILD_DIR)/$(APP_NAME)-linux-amd64
 
```
llama-swap-ui-out-dir.patch
```patch
diff --git a/vite.config.ts b/vite.config.ts
index 1a18997..2a8c60a 100644
--- a/vite.config.ts
+++ b/vite.config.ts
@@ -7,7 +7,7 @@ export default defineConfig({
   plugins: [react(), tailwindcss()],
   base: "/ui/",
   build: {
-    outDir: "../proxy/ui_dist",
+    outDir: "ui_dist",
     assetsDir: "assets",
   },
   server: {
```
