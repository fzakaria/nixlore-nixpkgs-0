From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] olivetin: inline `gen` and `webui` into main derivation
Date: Tue, 24 Mar 2026 20:45:26 +0000
Message-ID: <503151.patch.12c183f12fb2@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/12c183f12fb27aa6a1e0edb80f3c29c8256126b7
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4193ef0ccde98f1c6e36fb57b2c902c312e71554)
---
 pkgs/by-name/ol/olivetin/package.nix | 225 +++++++++++++--------------
 1 file changed, 109 insertions(+), 116 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 90b5bb036013..7a1abd1bfd5e 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -14,145 +14,138 @@
   nixosTests,
 }:
 
-buildGoModule (
-  finalAttrs:
+buildGoModule (finalAttrs: {
+  pname = "olivetin";
+  version = "2025.11.25";
 
-  let
-    gen = stdenvNoCC.mkDerivation {
-      pname = "olivetin-gen";
-      inherit (finalAttrs) version src;
+  src = fetchFromGitHub {
+    owner = "OliveTin";
+    repo = "OliveTin";
+    tag = finalAttrs.version;
+    hash = "sha256-HQLInEVXowWpDaSW/4bduUMdYsvQ0Rju1Rl2l9jupYA=";
+  };
 
-      nativeBuildInputs = [
-        writableTmpDirAsHomeHook
-        buf
-        protoc-gen-go
-        protoc-gen-go-grpc
-        grpc-gateway
-      ];
+  patches = [ ./update-go-sum.patch ];
 
-      buildPhase = ''
-        runHook preBuild
+  modRoot = "service";
 
-        pushd proto
-        buf generate
-        popd
+  vendorHash = "sha256-xSroaS6fwHrQ0s09uD3bkBZWWxbIndiOGL2JPvKzC6E=";
 
-        runHook postBuild
-      '';
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
 
-      installPhase = ''
-        runHook preInstall
+  __darwinAllowLocalNetworking = true;
 
-        cp -r service/gen $out
+  gen = stdenvNoCC.mkDerivation {
+    pname = "olivetin-gen";
+    inherit (finalAttrs) version src;
 
-        runHook postInstall
-      '';
-
-      postFixup = ''
-        find $out -type f -name '*.go' -exec \
-          sed -i -E 's|//.*protoc-gen-go(-grpc)? +v.*$||' {} +
-      '';
-
-      outputHashMode = "recursive";
-      outputHash = "sha256-wHqXsSV18mF/CfLQ0S4rGtT3QRcLnneYXAa8nXZaHpQ=";
-    };
-
-    webui = buildNpmPackage {
-      pname = "olivetin-webui";
-      inherit (finalAttrs) version src;
-
-      npmDepsHash = "sha256-a1BBNlGusdMlmDXgclGqkO8AywSd4DTQKkuBVzuzAfE=";
+    nativeBuildInputs = [
+      writableTmpDirAsHomeHook
+      buf
+      protoc-gen-go
+      protoc-gen-go-grpc
+      grpc-gateway
+    ];
 
-      sourceRoot = "${finalAttrs.src.name}/webui.dev";
+    buildPhase = ''
+      runHook preBuild
 
-      buildPhase = ''
-        runHook preBuild
+      pushd proto
+      buf generate
+      popd
 
-        npx parcel build --public-url "."
+      runHook postBuild
+    '';
 
-        runHook postBuild
-      '';
+    installPhase = ''
+      runHook preInstall
 
-      installPhase = ''
-        runHook preInstall
+      cp -r service/gen $out
 
-        cp -r dist $out
-        cp -r *.png $out
+      runHook postInstall
+    '';
 
-        runHook postInstall
-      '';
-    };
-  in
+    postFixup = ''
+      find $out -type f -name '*.go' -exec \
+        sed -i -E 's|//.*protoc-gen-go(-grpc)? +v.*$||' {} +
+    '';
 
-  {
-    pname = "olivetin";
-    version = "2025.11.25";
+    outputHashMode = "recursive";
+    outputHash = "sha256-wHqXsSV18mF/CfLQ0S4rGtT3QRcLnneYXAa8nXZaHpQ=";
+  };
 
-    src = fetchFromGitHub {
-      owner = "OliveTin";
-      repo = "OliveTin";
-      tag = finalAttrs.version;
-      hash = "sha256-HQLInEVXowWpDaSW/4bduUMdYsvQ0Rju1Rl2l9jupYA=";
-    };
+  webui = buildNpmPackage {
+    pname = "olivetin-webui";
+    inherit (finalAttrs) version src;
 
-    patches = [ ./update-go-sum.patch ];
+    npmDepsHash = "sha256-a1BBNlGusdMlmDXgclGqkO8AywSd4DTQKkuBVzuzAfE=";
 
-    modRoot = "service";
+    sourceRoot = "${finalAttrs.src.name}/webui.dev";
 
-    vendorHash = "sha256-xSroaS6fwHrQ0s09uD3bkBZWWxbIndiOGL2JPvKzC6E=";
+    buildPhase = ''
+      runHook preBuild
 
-    ldflags = [
-      "-s"
-      "-w"
-      "-X main.version=${finalAttrs.version}"
-    ];
+      npx parcel build --public-url "."
 
-    __darwinAllowLocalNetworking = true;
+      runHook postBuild
+    '';
 
-    nativeBuildInputs = [ installShellFiles ];
+    installPhase = ''
+      runHook preInstall
 
-    preBuild = ''
-      ln -s ${gen} gen
-      substituteInPlace internal/config/config.go \
-        --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${webui}"'
-      substituteInPlace internal/httpservers/webuiServer_test.go \
-        --replace-fail '"../webui/"' '"${webui}"'
-    '';
+      cp -r dist $out
+      cp -r *.png $out
 
-    postInstall = ''
-      installManPage ../var/manpage/OliveTin.1.gz
+      runHook postInstall
     '';
-
-    nativeInstallCheckInputs = [ versionCheckHook ];
-    versionCheckProgram = "${placeholder "out"}/bin/OliveTin";
-    versionCheckProgramArg = "-version";
-    doInstallCheck = true;
-
-    passthru = {
-      inherit gen webui;
-      tests = { inherit (nixosTests) olivetin; };
-      updateScript = ./update.sh;
-    };
-
-    meta = {
-      description = "Gives safe and simple access to predefined shell commands from a web interface";
-      homepage = "https://www.olivetin.app/";
-      downloadPage = "https://github.com/OliveTin/OliveTin";
-      changelog = "https://github.com/OliveTin/OliveTin/releases/tag/${finalAttrs.version}";
-      license = lib.licenses.agpl3Only;
-      maintainers = with lib.maintainers; [ defelo ];
-      mainProgram = "OliveTin";
-      knownVulnerabilities = [
-        "CVE-2026-27626: OS Command Injection via password argument type and webhook JSON extraction bypasses shell safety checks"
-        "CVE-2026-28342: Unauthenticated Denial of Service via Memory Exhaustion in PasswordHash API Endpoint"
-        "CVE-2026-28789: Unauthenticated DoS via concurrent map writes in OAuth2 state handling"
-        "CVE-2026-28790: Unauthenticated Action Termination via KillAction When Guests Must Login"
-        "CVE-2026-30223: JWT Audience Validation Bypass in Local Key and HMAC Modes"
-        "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
-        "CVE-2026-30225: RestartAction always runs actions as guest"
-        "CVE-2026-30233: View permission not being checked when returning dashboards"
-        "CVE-2026-31817: Unsafe parsing of UniqueTrackingId can be used to write files"
-      ];
-    };
-  }
-)
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  preBuild = ''
+    ln -s ${finalAttrs.gen} gen
+    substituteInPlace internal/config/config.go \
+      --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${finalAttrs.webui}"'
+    substituteInPlace internal/httpservers/webuiServer_test.go \
+      --replace-fail '"../webui/"' '"${finalAttrs.webui}"'
+  '';
+
+  postInstall = ''
+    installManPage ../var/manpage/OliveTin.1.gz
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/OliveTin";
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru = {
+    tests = { inherit (nixosTests) olivetin; };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Gives safe and simple access to predefined shell commands from a web interface";
+    homepage = "https://www.olivetin.app/";
+    downloadPage = "https://github.com/OliveTin/OliveTin";
+    changelog = "https://github.com/OliveTin/OliveTin/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "OliveTin";
+    knownVulnerabilities = [
+      "CVE-2026-27626: OS Command Injection via password argument type and webhook JSON extraction bypasses shell safety checks"
+      "CVE-2026-28342: Unauthenticated Denial of Service via Memory Exhaustion in PasswordHash API Endpoint"
+      "CVE-2026-28789: Unauthenticated DoS via concurrent map writes in OAuth2 state handling"
+      "CVE-2026-28790: Unauthenticated Action Termination via KillAction When Guests Must Login"
+      "CVE-2026-30223: JWT Audience Validation Bypass in Local Key and HMAC Modes"
+      "CVE-2026-30224: Session Fixation - Logout Fails to Invalidate Server-Side Session"
+      "CVE-2026-30225: RestartAction always runs actions as guest"
+      "CVE-2026-30233: View permission not being checked when returning dashboards"
+      "CVE-2026-31817: Unsafe parsing of UniqueTrackingId can be used to write files"
+    ];
+  };
+})
