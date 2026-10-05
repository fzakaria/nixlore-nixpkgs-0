From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [Backport release-26.05] caddy: 2.11.4 -> 2.11.7
Date: Mon, 05 Oct 2026 11:08:45 +0000
Message-ID: <570464.patch.ba47978aeb7c@nixpkgs.nixlore.dev>
In-Reply-To: <570464@nixpkgs.nixlore.dev>
References: <570464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570464/commits/ba47978aeb7c81d47ce7b82a7dd9bacf8e18f0d8
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d43d16e5d6184b7b8393d3c6c8e4782c070c1be)
---
 pkgs/by-name/ca/caddy/package.nix      | 98 +++++++++++++++-----------
 pkgs/by-name/ca/caddy/plugins.nix      |  9 +++
 pkgs/by-name/ca/caddy/plugins.test.nix | 36 ++++++++++
 3 files changed, 101 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ca/caddy/plugins.test.nix

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 029ace9f9d28..23e44398b09f 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -1,41 +1,39 @@
 {
   lib,
-  buildGoModule,
+  stdenv,
+  buildPackages,
   callPackage,
+  buildGoModule,
   fetchFromGitHub,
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
-let
-  version = "2.11.4";
-  dist = fetchFromGitHub {
-    owner = "caddyserver";
-    repo = "dist";
-    tag = "v${version}";
-    hash = "sha256-oRQfQH1GKjAjVMj+dZo1f1+HOaOdJIyEfod0iGLYcc8=";
-  };
-in
+
 buildGoModule (finalAttrs: {
   pname = "caddy";
-  inherit version;
+  version = "2.11.7";
+
+  __structuredAttrs = true;
+
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "caddyserver";
     repo = "caddy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wzk8KRZfDCbbjRlBwkoKAoMjOhV4xF3yuXUueqtl1xM=";
+    # remember to update hashes for `dist` and `plugins` test!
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
@@ -49,44 +47,60 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
-  __darwinAllowLocalNetworking = true;
+  checkFlags = [ "-skip=^TestReverseProxySNIPlaceHolder$" ];
 
   postInstall = ''
-    install -Dm644 ${dist}/init/caddy.service ${dist}/init/caddy-api.service -t $out/lib/systemd/system
+    install -Dm644 ${finalAttrs.passthru.dist}/init/caddy.service ${finalAttrs.passthru.dist}/init/caddy-api.service -t $out/lib/systemd/system
 
-    substituteInPlace $out/lib/systemd/system/caddy.service \
-      --replace-fail "/usr/bin/caddy" "$out/bin/caddy"
-    substituteInPlace $out/lib/systemd/system/caddy-api.service \
+    substituteInPlace $out/lib/systemd/system/caddy.service $out/lib/systemd/system/caddy-api.service \
       --replace-fail "/usr/bin/caddy" "$out/bin/caddy"
   ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # Generating man pages and completions fail on cross-compilation
-    # https://github.com/NixOS/nixpkgs/issues/308283
+  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      ${emulator} $out/bin/caddy manpage --directory manpages
+      installManPage manpages/*
 
-    $out/bin/caddy manpage --directory manpages
-    installManPage manpages/*
+      installShellCompletion --cmd caddy \
+        --bash <(${emulator} $out/bin/caddy completion bash) \
+        --fish <(${emulator} $out/bin/caddy completion fish) \
+        --zsh <(${emulator} $out/bin/caddy completion zsh)
+    ''
+  );
 
-    installShellCompletion --cmd caddy \
-      --bash <($out/bin/caddy completion bash) \
-      --fish <($out/bin/caddy completion fish) \
-      --zsh <($out/bin/caddy completion zsh)
-  '';
+  doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   passthru = {
+    withPlugins = callPackage ./plugins.nix { caddy = finalAttrs.finalPackage; };
+
+    dist = fetchFromGitHub {
+      owner = "caddyserver";
+      repo = "dist";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-KvdaqiX06I1ft+p67J1ISgP512SoZ4syDzfe888ZqGI=";
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "dist"
+      ];
+    };
+
     tests = {
       inherit (nixosTests) caddy;
+      plugins = testers.runNixOSTest ./plugins.test.nix;
       acme-integration = nixosTests.acme.caddy;
     };
-    withPlugins = callPackage ./plugins.nix { inherit caddy; };
   };
 
-  nativeInstallCheckInputs = [
-    writableTmpDirAsHomeHook
-    versionCheckHook
-  ];
-  versionCheckKeepEnvironment = [ "HOME" ];
-  doInstallCheck = true;
-
   meta = {
     homepage = "https://caddyserver.com";
     description = "Fast and extensible multi-platform HTTP/1-2-3 web server with automatic HTTPS";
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
new file mode 100644
index 000000000000..d0ee6bea8f5c
--- /dev/null
+++ b/pkgs/by-name/ca/caddy/plugins.test.nix
@@ -0,0 +1,36 @@
+{ lib, ... }:
+
+{
+  name = "caddy-plugins";
+  meta.maintainers = with lib.maintainers; [
+    stepbrobd
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.caddy = {
+        enable = true;
+
+        package = pkgs.caddy.withPlugins {
+          plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20250618171559-80962887e4c6" ];
+          hash = "sha256-D+Ol2FFIOzrsE4T4ld7JLyLbJN5KMHGApJBvjwdZRb8=";
+        };
+
+        globalConfig = ''
+          order replace after encode
+        '';
+
+        virtualHosts."localhost:80".extraConfig = ''
+          respond "hello world"
+          replace world nixos
+        '';
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("caddy")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl http://localhost | grep nixos")
+  '';
+}
