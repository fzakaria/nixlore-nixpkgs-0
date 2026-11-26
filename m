From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] hister: 0.21.0 -> 0.22.0; rename to nogon
Date: Thu, 26 Nov 2026 13:22:50 +0000
Message-ID: <593627.patch.b47d5f4a3a45@nixpkgs.nixlore.dev>
In-Reply-To: <593627@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627/commits/b47d5f4a3a45eff683b301ecbfc76124bf61aa4b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/hi/hister/package.nix | 102 ----------------------------
 pkgs/by-name/no/nogon/package.nix  | 103 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix         |   1 +
 3 files changed, 104 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/by-name/hi/hister/package.nix
 create mode 100644 pkgs/by-name/no/nogon/package.nix

diff --git a/pkgs/by-name/hi/hister/package.nix b/pkgs/by-name/hi/hister/package.nix
deleted file mode 100644
index be516ca2179b..000000000000
--- a/pkgs/by-name/hi/hister/package.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  buildNpmPackage,
-  fetchFromGitHub,
-  nodejs_22,
-  sqlite,
-  yt-dlp-light,
-  makeBinaryWrapper,
-  nix-update-script,
-  pkg-config,
-  versionCheckHook,
-  nixosTests,
-}:
-buildGoModule (finalAttrs: {
-  pname = "hister";
-  version = "0.21.0";
-
-  src = fetchFromGitHub {
-    owner = "asciimoo";
-    repo = "hister";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4B7RkqhuuEfXYxvmkoU4yHVFw5M8KJsa3E30g0sYvx0=";
-  };
-
-  __structuredAttrs = true;
-
-  vendorHash = "sha256-RoViVw/r/BzAmq5qG3AGAX5LnuJUGdRQQ5ubFXElM04=";
-  proxyVendor = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    makeBinaryWrapper
-  ];
-  buildInputs = [ sqlite ];
-
-  tags = [ "libsqlite3" ];
-
-  preBuild = ''
-    mkdir -p server/static/app
-    cp -r ${finalAttrs.passthru.frontend}/* server/static/app/
-  '';
-
-  ldflags = [
-    "-s"
-  ];
-
-  subPackages = [ "." ];
-
-  postInstall = ''
-    wrapProgram $out/bin/hister \
-      --prefix PATH : ${lib.makeBinPath [ yt-dlp-light ]}
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru = {
-    frontend = (buildNpmPackage.override { nodejs = nodejs_22; }) {
-      pname = "${finalAttrs.pname}-frontend";
-      inherit (finalAttrs) version src;
-
-      strictDeps = true;
-
-      npmWorkspace = "webui/app";
-      npmDepsFetcherVersion = 2;
-      npmDepsHash = "sha256-1agWFtnCag5gFRobWXg34itd6z2KSq4/ZauEJ7x9W7E=";
-
-      # vite 8's rolldown pipeline does a dns.lookup('localhost') during `vite build`
-      # which fails in darwin's relaxed sandbox without loopback access
-      __darwinAllowLocalNetworking = true;
-
-      preBuild = ''
-        patchShebangs webui
-      '';
-
-      installPhase = ''
-        runHook preInstall
-        mkdir -p "$out"
-        cp -r webui/app/build/* "$out/"
-        runHook postInstall
-      '';
-    };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "frontend"
-      ];
-    };
-    tests = { inherit (nixosTests) hister; };
-  };
-
-  meta = {
-    changelog = "https://github.com/asciimoo/hister/releases/tag/v${finalAttrs.version}";
-    description = "Web history on steroids - blazing fast, content-based search for visited websites";
-    homepage = "https://github.com/asciimoo/hister";
-    license = lib.licenses.agpl3Plus;
-    mainProgram = "hister";
-    maintainers = with lib.maintainers; [ _4evy ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/no/nogon/package.nix b/pkgs/by-name/no/nogon/package.nix
new file mode 100644
index 000000000000..88268e58cc04
--- /dev/null
+++ b/pkgs/by-name/no/nogon/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  sqlite,
+  yt-dlp-light,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  nixosTests,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nogon";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "asciimoo";
+    repo = "nogon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tzaB2PmBtxJQlMy/4FV0ZwARmjmtu6VFa8j9pCAxS0s=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-BXs1VMZWxoLXvI2hDeiJoJIFwpz2xPCHg7NzegNrJ8o=";
+  proxyVendor = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeBinaryWrapper
+  ];
+  buildInputs = [ sqlite ];
+
+  tags = [ "libsqlite3" ];
+
+  preBuild = ''
+    mkdir -p server/static/app
+    cp -r ${finalAttrs.passthru.frontend}/* server/static/app/
+  '';
+
+  ldflags = [
+    "-s"
+  ];
+
+  subPackages = [ "." ];
+
+  postInstall = ''
+    wrapProgram $out/bin/nogon \
+      --prefix PATH : ${lib.makeBinPath [ yt-dlp-light ]}
+    ln -s nogon $out/bin/hister
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    frontend = buildNpmPackage {
+      pname = "nogon-frontend";
+      inherit (finalAttrs) version src;
+
+      strictDeps = true;
+
+      npmWorkspace = "webui/app";
+      npmDepsFetcherVersion = 2;
+      npmDepsHash = "sha256-H15/vZbtJWqswRCLDPKcGJ2mvkek4Umo8V8G0dHaJW8=";
+
+      # vite 8's rolldown pipeline does a dns.lookup('localhost') during `vite build`
+      # which fails in darwin's relaxed sandbox without loopback access
+      __darwinAllowLocalNetworking = true;
+
+      preBuild = ''
+        patchShebangs webui
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out"
+        cp -r webui/app/build/* "$out/"
+        runHook postInstall
+      '';
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+    tests = { inherit (nixosTests) nogon; };
+  };
+
+  meta = {
+    changelog = "https://github.com/asciimoo/nogon/releases/tag/v${finalAttrs.version}";
+    description = "Web history on steroids - blazing fast, content-based search for visited websites";
+    downloadPage = "https://github.com/asciimoo/nogon";
+    homepage = "https://nogon.eu";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "nogon";
+    maintainers = with lib.maintainers; [ _4evy ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ef78b5a7f09..6e07e6bebb66 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1251,6 +1251,7 @@ mapAliases {
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
+  hister = warnAlias "'hister' has been renamed to 'nogon'" nogon; # Added 2026-11-25
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
   honk = throw "'honk' has been removed due to lack of maintenance upstream, and repository is now no longer existing"; # Added 2026-04-16
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
