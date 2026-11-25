From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] olivetin: drop
Date: Wed, 25 Nov 2026 09:02:26 +0000
Message-ID: <592941.patch.e14ddd056f91@nixpkgs.nixlore.dev>
In-Reply-To: <592941@nixpkgs.nixlore.dev>
References: <592941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592941/commits/e14ddd056f915d8a8a3f19c9eae44acf69a3432c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/olivetin.nix                     |   9 +-
 pkgs/by-name/ol/olivetin/package.nix         | 155 -------------------
 pkgs/by-name/ol/olivetin/update-go-sum.patch |  24 ---
 pkgs/by-name/ol/olivetin/update.sh           |   9 --
 pkgs/top-level/aliases.nix                   |   1 +
 5 files changed, 4 insertions(+), 194 deletions(-)
 delete mode 100644 pkgs/by-name/ol/olivetin/package.nix
 delete mode 100644 pkgs/by-name/ol/olivetin/update-go-sum.patch
 delete mode 100755 pkgs/by-name/ol/olivetin/update.sh

diff --git a/nixos/tests/olivetin.nix b/nixos/tests/olivetin.nix
index 552ff24ff282..cb6254ee8fbb 100644
--- a/nixos/tests/olivetin.nix
+++ b/nixos/tests/olivetin.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ lib, ... }:
 
 {
   name = "olivetin";
@@ -47,11 +47,8 @@
     machine.wait_for_open_port(8000)
 
     def start_action(action):
-      if "${config.nodes.machine.services.olivetin.package.releaseSeries}" == "2k":
-        cmd = f"curl http://localhost:8000/api/StartActionByGetAndWait/{action}"
-      else:
-        req = {"actionId": action}
-        cmd = f"curl -H 'Content-Type: application/json' http://localhost:8000/api/olivetin.api.v1.OliveTinApiService/StartActionAndWait -d {shlex.quote(json.dumps(req))}"
+      req = {"actionId": action}
+      cmd = f"curl -H 'Content-Type: application/json' http://localhost:8000/api/olivetin.api.v1.OliveTinApiService/StartActionAndWait -d {shlex.quote(json.dumps(req))}"
 
       return json.loads(machine.succeed(cmd))
 
diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
deleted file mode 100644
index 219c7367d106..000000000000
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-  stdenvNoCC,
-  writableTmpDirAsHomeHook,
-  buf,
-  protoc-gen-go,
-  protoc-gen-go-grpc,
-  grpc-gateway,
-  buildNpmPackage,
-  installShellFiles,
-  versionCheckHook,
-  nixosTests,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "olivetin";
-  version = "2025.11.25";
-
-  src = fetchFromGitHub {
-    owner = "OliveTin";
-    repo = "OliveTin";
-    tag = finalAttrs.version;
-    hash = "sha256-HQLInEVXowWpDaSW/4bduUMdYsvQ0Rju1Rl2l9jupYA=";
-  };
-
-  patches = [ ./update-go-sum.patch ];
-
-  modRoot = "service";
-
-  vendorHash = "sha256-xSroaS6fwHrQ0s09uD3bkBZWWxbIndiOGL2JPvKzC6E=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  gen = stdenvNoCC.mkDerivation {
-    pname = "olivetin-gen";
-    inherit (finalAttrs) version src;
-
-    nativeBuildInputs = [
-      writableTmpDirAsHomeHook
-      buf
-      protoc-gen-go
-      protoc-gen-go-grpc
-      grpc-gateway
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      pushd proto
-      buf generate
-      popd
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r service/gen $out
-
-      runHook postInstall
-    '';
-
-    postFixup = ''
-      find $out -type f -name '*.go' -exec \
-        sed -i -E 's|//.*protoc-gen-go(-grpc)? +v.*$||' {} +
-    '';
-
-    outputHashMode = "recursive";
-    outputHash = "sha256-fTsJE9ymtJ0TU2OhXLE+XfEOckFMG7IPi0IHHAmN84s=";
-  };
-
-  webui = buildNpmPackage {
-    pname = "olivetin-webui";
-    inherit (finalAttrs) version src;
-
-    npmDepsHash = "sha256-a1BBNlGusdMlmDXgclGqkO8AywSd4DTQKkuBVzuzAfE=";
-
-    sourceRoot = "${finalAttrs.src.name}/webui.dev";
-
-    buildPhase = ''
-      runHook preBuild
-
-      npx parcel build --public-url "."
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r dist $out
-      cp -r *.png $out
-
-      runHook postInstall
-    '';
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  preBuild = ''
-    ln -s ${finalAttrs.gen} gen
-    substituteInPlace internal/config/config.go \
-      --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${finalAttrs.webui}"'
-    substituteInPlace internal/httpservers/webuiServer_test.go \
-      --replace-fail '"../webui/"' '"${finalAttrs.webui}"'
-  '';
-
-  postInstall = ''
-    installManPage ../var/manpage/OliveTin.1.gz
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "-version";
-  doInstallCheck = true;
-
-  passthru = {
-    tests.olivetin = nixosTests.olivetin.extendNixOS {
-      module = {
-        services.olivetin.package = finalAttrs.finalPackage;
-      };
-    };
-    releaseSeries = "2k";
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    description = "Gives safe and simple access to predefined shell commands from a web interface";
-    homepage = "https://www.olivetin.app/";
-    downloadPage = "https://github.com/OliveTin/OliveTin";
-    changelog = "https://github.com/OliveTin/OliveTin/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ defelo ];
-    mainProgram = "OliveTin";
-    knownVulnerabilities = [
-      "CVE-2026-27626: OS Command Injection via password argument type and webhook JSON extraction bypasses shell safety checks"
-      "CVE-2026-28342: Unauthenticated Denial of Service via Memory Exhaustion in PasswordHash API Endpoint"
-      "CVE-2026-28789: Unauthenticated DoS via concurrent map writes in OAuth2 state handling"
-      "CVE-2026-28790: Unauthenticated Action Termination via KillAction When Guests Must Login"
-      "CVE-2026-30223: JWT Audience Validation Bypass in Local Key and HMAC Modes"
-      "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
-      "CVE-2026-30225: RestartAction always runs actions as guest"
-      "CVE-2026-30233: View permission not being checked when returning dashboards"
-      "CVE-2026-31817: Unsafe parsing of UniqueTrackingId can be used to write files"
-    ];
-  };
-})
diff --git a/pkgs/by-name/ol/olivetin/update-go-sum.patch b/pkgs/by-name/ol/olivetin/update-go-sum.patch
deleted file mode 100644
index d800f8176d88..000000000000
--- a/pkgs/by-name/ol/olivetin/update-go-sum.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 782cb39078967f1ad33dac1518c5a5b0e9f200c9 Mon Sep 17 00:00:00 2001
-From: Defelo <mail@defelo.de>
-Date: Tue, 25 Nov 2025 17:42:18 +0100
-Subject: [PATCH 1/1] update go.sum
-
----
- service/go.sum | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/service/go.sum b/service/go.sum
-index ef8dc72..89b4c1f 100644
---- a/service/go.sum
-+++ b/service/go.sum
-@@ -349,6 +349,7 @@ github.com/stretchr/testify v1.8.0/go.mod h1:yNjHg4UonilssWZ8iaSj1OCr/vHnekPRkoO
- github.com/stretchr/testify v1.8.1/go.mod h1:w2LPCIKwWwSfY2zedu0+kehJoqGctiVI29o6fzry7u4=
- github.com/stretchr/testify v1.10.0 h1:Xv5erBjTwe/5IxqUQTdXv5kgmIvbHo3QQyRwhJsOfJA=
- github.com/stretchr/testify v1.10.0/go.mod h1:r2ic/lqez/lEtzL7wO/rwa5dbSLXVDPFyf8C91i36aY=
-+github.com/stretchr/testify v1.11.1 h1:7s2iGBzp5EwR7/aIZr8ao5+dra3wiQyKjjFuvgVKu7U=
- github.com/stretchr/testify v1.11.1/go.mod h1:wZwfW3scLgRK+23gO65QZefKpKQRnfz6sD981Nm4B6U=
- github.com/subosito/gotenv v1.6.0 h1:9NlTDc1FTs4qu0DDq7AEtTPNw6SVm7uBMsUCUjABIf8=
- github.com/subosito/gotenv v1.6.0/go.mod h1:Dk4QP5c2W3ibzajGcXpNraDfq2IrhjMIvMSWPKKo0FU=
--- 
-2.51.2
-
diff --git a/pkgs/by-name/ol/olivetin/update.sh b/pkgs/by-name/ol/olivetin/update.sh
deleted file mode 100755
index 72c12040457f..000000000000
--- a/pkgs/by-name/ol/olivetin/update.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update common-updater-scripts
-
-set -euo pipefail
-
-nix-update olivetin --src-only --version-regex '^(2\d+\.\d+\.\d+)$'
-update-source-version olivetin --source-key=gen --ignore-same-version
-update-source-version olivetin --source-key=webui.npmDeps --ignore-same-version
-update-source-version olivetin --source-key=goModules --ignore-same-version
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ee5de367cec..59c7aba3a492 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2054,6 +2054,7 @@ mapAliases {
   oil = throw "'oil' has been renamed to/replaced by 'oils-for-unix'"; # Converted to throw 2025-10-27
   olaris-server = throw "'olaris-server' has been removed as it failed to build since 2024"; # Added 2026-01-15
   olive-editor = throw "'olive-editor' has been removed as it is unmaintained upstream and broken"; # Added 2026-05-22
+  olivetin = throw "'olivetin' has been removed because it has reached its end of life. Please upgrade to `olivetin-3k` (the 3000.x release series of olivetin)."; # Added 2026-11-26
   omni-gtk-theme = throw "'omni-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   omxplayer = throw "'omxplayer' has been removed because it depends on a severely outdated upstream, a severely outdated FFmpeg, and the new upstream was deprecated since 2020. Please use 'vlc' instead."; # Added 2026-07-24
   oneDNN = onednn; # Added 2026-02-08
