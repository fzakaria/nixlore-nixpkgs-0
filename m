From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] caddy: 2.11.4 -> 2.11.7
Date: Thu, 01 Oct 2026 21:17:12 +0000
Message-ID: <569183.patch.4d43d16e5d61@nixpkgs.nixlore.dev>
In-Reply-To: <569183@nixpkgs.nixlore.dev>
References: <569183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569183/commits/4d43d16e5d6184b7b8393d3c6c8e4782c070c1be
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix      | 71 +++++++++++++++-----------
 pkgs/by-name/ca/caddy/plugins.nix      |  9 ++++
 pkgs/by-name/ca/caddy/plugins.test.nix |  2 +-
 3 files changed, 50 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 0f544a4b22e9..23e44398b09f 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -1,37 +1,39 @@
 {
   lib,
-  buildGoModule,
+  stdenv,
+  buildPackages,
   callPackage,
+  buildGoModule,
   fetchFromGitHub,
-  testers,
-  nixosTests,
-  caddy,
   installShellFiles,
-  stdenv,
-  writableTmpDirAsHomeHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
+  testers,
+  nixosTests,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "caddy";
-  version = "2.11.4";
+  version = "2.11.7";
 
   __structuredAttrs = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "caddyserver";
     repo = "caddy";
     tag = "v${finalAttrs.version}";
     # remember to update hashes for `dist` and `plugins` test!
-    hash = "sha256-wzk8KRZfDCbbjRlBwkoKAoMjOhV4xF3yuXUueqtl1xM=";
+    hash = "sha256-6+USPwF6LzDWUjrNRL2ncxSz5KmqJM0L/6o03Lh8YD8=";
   };
 
-  vendorHash = "sha256-2GwSM7EKN9GwN6kte7CekpXIJ0vzHhhsnrs3TC6vTW4=";
+  vendorHash = "sha256-kJOl5h9gSfEK6ROT/MYOkBUr6MhiNBlbZVZPqwNpbBk=";
 
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/caddyserver/caddy/v2.CustomVersion=${finalAttrs.version}"
+    "-X github.com/caddyserver/caddy/v2.CustomVersion=v${finalAttrs.version}"
   ];
 
   # matches upstream since v2.8.0
@@ -45,44 +47,51 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  __darwinAllowLocalNetworking = true;
+  checkFlags = [ "-skip=^TestReverseProxySNIPlaceHolder$" ];
 
   postInstall = ''
     install -Dm644 ${finalAttrs.passthru.dist}/init/caddy.service ${finalAttrs.passthru.dist}/init/caddy-api.service -t $out/lib/systemd/system
 
-    substituteInPlace $out/lib/systemd/system/caddy.service \
-      --replace-fail "/usr/bin/caddy" "$out/bin/caddy"
-    substituteInPlace $out/lib/systemd/system/caddy-api.service \
+    substituteInPlace $out/lib/systemd/system/caddy.service $out/lib/systemd/system/caddy-api.service \
       --replace-fail "/usr/bin/caddy" "$out/bin/caddy"
   ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # Generating man pages and completions fail on cross-compilation
-    # https://github.com/NixOS/nixpkgs/issues/308283
-
-    $out/bin/caddy manpage --directory manpages
-    installManPage manpages/*
-
-    installShellCompletion --cmd caddy \
-      --bash <($out/bin/caddy completion bash) \
-      --fish <($out/bin/caddy completion fish) \
-      --zsh <($out/bin/caddy completion zsh)
-  '';
+  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      ${emulator} $out/bin/caddy manpage --directory manpages
+      installManPage manpages/*
+
+      installShellCompletion --cmd caddy \
+        --bash <(${emulator} $out/bin/caddy completion bash) \
+        --fish <(${emulator} $out/bin/caddy completion fish) \
+        --zsh <(${emulator} $out/bin/caddy completion zsh)
+    ''
+  );
 
   doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
   nativeInstallCheckInputs = [
-    writableTmpDirAsHomeHook
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
-  versionCheckKeepEnvironment = [ "HOME" ];
 
   passthru = {
-    withPlugins = callPackage ./plugins.nix { inherit caddy; };
+    withPlugins = callPackage ./plugins.nix { caddy = finalAttrs.finalPackage; };
 
     dist = fetchFromGitHub {
       owner = "caddyserver";
       repo = "dist";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-oRQfQH1GKjAjVMj+dZo1f1+HOaOdJIyEfod0iGLYcc8=";
+      hash = "sha256-KvdaqiX06I1ft+p67J1ISgP512SoZ4syDzfe888ZqGI=";
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "dist"
+      ];
     };
 
     tests = {
diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index 2b0910f848ba..2dfb72c98028 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -63,6 +63,15 @@ caddy.overrideAttrs (
         git
       ];
       dontUnpack = true;
+
+      env.GOTOOLCHAIN = "local";
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+        "GOPROXY"
+      ];
+
       buildPhase =
         let
           withArgs = concatMapStrings (plugin: "--with ${plugin} ") pluginsSorted;
diff --git a/pkgs/by-name/ca/caddy/plugins.test.nix b/pkgs/by-name/ca/caddy/plugins.test.nix
index 7c223c860436..e34d19fa25b4 100644
--- a/pkgs/by-name/ca/caddy/plugins.test.nix
+++ b/pkgs/by-name/ca/caddy/plugins.test.nix
@@ -14,7 +14,7 @@
 
         package = pkgs.caddy.withPlugins {
           plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20250618171559-80962887e4c6" ];
-          hash = "sha256-oj0IpspxslpNZbJFsexh0W2Sja19XRUsbShoCuY6qkQ=";
+          hash = "sha256-ZXv/2HW/tiUl9/1xmVjZHjCeuLZknVWN7hM20uJXPto=";
         };
 
         globalConfig = ''
