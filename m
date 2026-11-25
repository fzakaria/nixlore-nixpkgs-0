From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: 8.40.0 -> 9.9.2
Date: Wed, 25 Nov 2026 12:50:41 +0000
Message-ID: <593048.patch.20e48bf866fa@nixpkgs.nixlore.dev>
In-Reply-To: <593048@nixpkgs.nixlore.dev>
References: <593048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593048/commits/20e48bf866fa6c7f15a669ba44d1b46e8b864c6a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff3224effb7ddce84b674ade5f77dc7abea72a4b)
---
 nixos/modules/services/misc/gotenberg.nix     | 130 ++++++++----------
 nixos/tests/gotenberg.nix                     |   5 +-
 .../gotenberg/lok-script-xlb-writable.patch   |  13 ++
 pkgs/by-name/go/gotenberg/package.nix         | 103 +++++---------
 4 files changed, 110 insertions(+), 141 deletions(-)
 create mode 100644 pkgs/by-name/go/gotenberg/lok-script-xlb-writable.patch

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index eb924966b4b2..b80108dbf409 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -16,11 +16,6 @@ let
     "--chromium-max-queue-size=${toString cfg.chromium.maxQueueSize}"
     "--libreoffice-restart-after=${toString cfg.libreoffice.restartAfter}"
     "--libreoffice-max-queue-size=${toString cfg.libreoffice.maxQueueSize}"
-    "--pdfengines-merge-engines=${lib.concatStringsSep "," cfg.pdfEngines.merge}"
-    "--pdfengines-convert-engines=${lib.concatStringsSep "," cfg.pdfEngines.convert}"
-    "--pdfengines-read-metadata-engines=${lib.concatStringsSep "," cfg.pdfEngines.readMetadata}"
-    "--pdfengines-write-metadata-engines=${lib.concatStringsSep "," cfg.pdfEngines.writeMetadata}"
-    "--api-download-from-allow-list=${cfg.downloadFrom.allowList}"
     "--api-download-from-max-retry=${toString cfg.downloadFrom.maxRetries}"
   ]
   ++ optional cfg.enableBasicAuth "--api-enable-basic-auth"
@@ -29,13 +24,18 @@ let
   ++ optional cfg.chromium.disableRoutes "--chromium-disable-routes"
   ++ optional cfg.libreoffice.autoStart "--libreoffice-auto-start"
   ++ optional cfg.libreoffice.disableRoutes "--libreoffice-disable-routes"
-  ++ optional cfg.pdfEngines.disableRoutes "--pdfengines-disable-routes"
+  ++ optional cfg.pdf.disableRoutes "--pdf-disable-routes"
+  ++ optional (
+    cfg.downloadFrom.allowList != null
+  ) "--api-download-from-allow-list=${cfg.downloadFrom.allowList}"
   ++ optional (
     cfg.downloadFrom.denyList != null
   ) "--api-download-from-deny-list=${cfg.downloadFrom.denyList}"
+  ++ optional cfg.downloadFrom.denyPrivateIPs "--api-download-from-deny-private-ips"
+  ++ optional cfg.downloadFrom.denyPublicIPs "--api-download-from-deny-public-ips"
   ++ optional cfg.downloadFrom.disable "--api-disable-download-from"
   ++ optional (cfg.bodyLimit != null) "--api-body-limit=${cfg.bodyLimit}"
-  ++ lib.optionals (cfg.extraArgs != [ ]) cfg.extraArgs;
+  ++ cfg.extraArgs;
 
   inherit (lib)
     mkEnableOption
@@ -48,13 +48,42 @@ let
     ;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "gotenberg"
+      "pdfEngines"
+      "merge"
+    ] "In Gotenberg 9 PDF engine selection was removed and the new litho PDF engine is always used.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "gotenberg"
+      "pdfEngines"
+      "convert"
+    ] "In Gotenberg 9 PDF engine selection was removed and the new litho PDF engine is always used.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "gotenberg"
+      "pdfEngines"
+      "readMetadata"
+    ] "In Gotenberg 9 PDF engine selection was removed and the new litho PDF engine is always used.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "gotenberg"
+      "pdfEngines"
+      "writeMetadata"
+    ] "In Gotenberg 9 PDF engine selection was removed and the new litho PDF engine is always used.")
+    (lib.mkRenamedOptionModule
+      [ "services" "gotenberg" "pdfEngines" "disableRoutes" ]
+      [ "services" "gotenberg" "pdf" "disableRoutes" ]
+    )
+  ];
+
   options = {
     services.gotenberg = {
       enable = mkEnableOption "Gotenberg, a stateless API for PDF files";
 
-      # Users can override only gotenberg, libreoffice and chromium if they want to (eg. ungoogled-chromium, different LO version, etc)
-      # Don't allow setting the qpdf, pdftk, or unoconv paths, as those are very stable
-      # and there's only one version of each.
+      # Users can override gotenberg, libreoffice and chromium.
       package = mkPackageOption pkgs "gotenberg" { };
 
       port = mkOption {
@@ -135,8 +164,11 @@ in
       downloadFrom = {
         allowList = mkOption {
           type = types.nullOr types.str;
-          default = ".*";
-          description = "Allow these URLs to be used in the `downloadFrom` API field. Accepts a regular expression.";
+          default = null;
+          description = ''
+            Restrict URLs accepted in the `downloadFrom` API field. Accepts a regular expression.
+            Matching URLs bypass the private and public IP checks.
+          '';
         };
         denyList = mkOption {
           type = types.nullOr types.str;
@@ -148,6 +180,16 @@ in
           default = 4;
           description = "The maximum amount of times to retry downloading a file specified with `downloadFrom`.";
         };
+        denyPrivateIPs = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Reject `downloadFrom` URLs resolving to private or otherwise non-public IP addresses.";
+        };
+        denyPublicIPs = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Reject `downloadFrom` URLs resolving to public IP addresses.";
+        };
         disable = mkOption {
           type = types.bool;
           default = false;
@@ -156,7 +198,7 @@ in
       };
 
       libreoffice = {
-        package = mkPackageOption pkgs "libreoffice" { };
+        package = mkPackageOption pkgs "libreoffice-unwrapped" { };
 
         restartAfter = mkOption {
           type = types.ints.unsigned;
@@ -183,60 +225,11 @@ in
         };
       };
 
-      pdfEngines = {
-        merge = mkOption {
-          type = types.listOf (
-            types.enum [
-              "qpdf"
-              "pdfcpu"
-              "pdftk"
-            ]
-          );
-          default = [
-            "qpdf"
-            "pdfcpu"
-            "pdftk"
-          ];
-          description = "PDF Engines to use for merging files.";
-        };
-        convert = mkOption {
-          type = types.listOf (
-            types.enum [
-              "libreoffice-pdfengine"
-            ]
-          );
-          default = [
-            "libreoffice-pdfengine"
-          ];
-          description = "PDF Engines to use for converting files.";
-        };
-        readMetadata = mkOption {
-          type = types.listOf (
-            types.enum [
-              "exiftool"
-            ]
-          );
-          default = [
-            "exiftool"
-          ];
-          description = "PDF Engines to use for reading metadata from files.";
-        };
-        writeMetadata = mkOption {
-          type = types.listOf (
-            types.enum [
-              "exiftool"
-            ]
-          );
-          default = [
-            "exiftool"
-          ];
-          description = "PDF Engines to use for writing metadata to files.";
-        };
-
+      pdf = {
         disableRoutes = mkOption {
           type = types.bool;
           default = false;
-          description = "Disable routes related to PDF engines.";
+          description = "Disable PDF processing routes.";
         };
       };
 
@@ -276,15 +269,6 @@ in
           See `services.gotenberg.enableBasicAuth` for the names of those variables.
         '';
       }
-      {
-        assertion = !(lib.isList cfg.pdfEngines);
-        message = ''
-          Setting `services.gotenberg.pdfEngines` to a list is now deprecated.
-          Use the new `pdfEngines.mergeEngines`, `pdfEngines.convertEngines`, `pdfEngines.readMetadataEngines`, and `pdfEngines.writeMetadataEngines` settings instead.
-
-          The previous option was using a method that is now deprecated by upstream.
-        '';
-      }
     ];
 
     systemd.services.gotenberg = {
diff --git a/nixos/tests/gotenberg.nix b/nixos/tests/gotenberg.nix
index 0c4278968407..53b063585134 100644
--- a/nixos/tests/gotenberg.nix
+++ b/nixos/tests/gotenberg.nix
@@ -23,11 +23,10 @@
     # Ensure healthcheck endpoint succeeds
     machine.succeed("curl http://localhost:3000/health")
 
-    # Convert a document through LibreOffice; updateIndexes=false makes
-    # Gotenberg pass a flag only its unoconv fork understands
+    # Convert a document through LibreOffice.
     machine.succeed("echo hello > /tmp/test.txt")
     machine.succeed(
-        "curl -sf -F files=@/tmp/test.txt -F updateIndexes=false"
+        "curl -sf -F files=@/tmp/test.txt"
         " -o /tmp/test.pdf http://localhost:3000/forms/libreoffice/convert"
     )
     machine.succeed("head -c 4 /tmp/test.pdf | grep -q '%PDF'")
diff --git a/pkgs/by-name/go/gotenberg/lok-script-xlb-writable.patch b/pkgs/by-name/go/gotenberg/lok-script-xlb-writable.patch
new file mode 100644
index 000000000000..f7aaa6618b89
--- /dev/null
+++ b/pkgs/by-name/go/gotenberg/lok-script-xlb-writable.patch
@@ -0,0 +1,13 @@
+diff --git a/pkg/lok/internal/profile/profile.go b/pkg/lok/internal/profile/profile.go
+--- a/pkg/lok/internal/profile/profile.go
++++ b/pkg/lok/internal/profile/profile.go
+@@ -83,4 +83,9 @@ func registerModule(scriptXLB string) error {
+ 	merged := content[:idx] + ` <library:element library:name="LokGeometry"/>` + "\n" + content[idx:]
+ 
+-	return os.WriteFile(scriptXLB, []byte(merged), 0o600) //nolint:gosec // scriptXLB is inside the private profile directory Init creates, not a caller-controlled path
++	// LibreOffice preserves the preset's file permissions from the nix store when copying it into the private profile.
++ // Make it writable before writing to it.
++	if err := os.Chmod(scriptXLB, 0o600); err != nil {
++		return fmt.Errorf("making library index writable: %w", err)
++	}
++	return os.WriteFile(scriptXLB, []byte(merged), 0o600)
diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 1e9e9ca1135f..a95b0b17b346 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -1,69 +1,50 @@
 {
   lib,
-  buildGo127Module,
+  buildGoModule,
   chromium,
   fetchFromGitHub,
-  libreoffice,
+  libreoffice-unwrapped,
   makeBinaryWrapper,
-  pdftk,
-  qpdf,
   mktemp,
   makeFontsConf,
   liberation_ttf_v2,
-  exiftool,
-  pdfcpu,
-  makeWrapper,
   nixosTests,
   nix-update-script,
-  stdenvNoCC,
 }:
 let
   fontsConf = makeFontsConf { fontDirectories = [ liberation_ttf_v2 ]; };
-  jre' = libreoffice.unwrapped.jdk;
-  libreoffice' = "${libreoffice}/lib/libreoffice/program/soffice.bin";
-  inherit (lib) getExe;
+  libreoffice' = "${libreoffice-unwrapped}/lib/libreoffice/program/soffice.bin";
 
-  unoconverter = stdenvNoCC.mkDerivation (finalAttrs: {
-    pname = "unoconverter";
-    version = "0.5.0";
+  lok = buildGoModule (finalAttrs: {
+    pname = "lok";
+    version = "0.0.7";
 
     src = fetchFromGitHub {
       owner = "gotenberg";
-      repo = "unoconverter";
+      repo = "lok";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YxhZjsT/NkuzacQsWxLy5CkM2OMoBrLPR89Njy3Iexg=";
+      hash = "sha256-PE68kH2CQoZDiL1+nIucsdlrfp/YDyRA34xbfbpELaA=";
     };
 
-    postPatch = ''
-      substituteInPlace unoconv \
-        --replace-fail "#!/usr/bin/env python" "#!${libreoffice.unwrapped.python.interpreter}"
-    '';
+    patches = [ ./lok-script-xlb-writable.patch ];
 
-    nativeBuildInputs = [
-      makeWrapper
-    ];
+    vendorHash = "sha256-t/vz/vbFS2B3L8igwbcSAddZ5pCHZvq/tiqUwLsvU3c=";
 
-    installPhase = ''
-      runHook preInstall
+    buildInputs = [ libreoffice-unwrapped ];
 
-      install -Dt $out/bin unoconv
-      wrapProgram "$out/bin/unoconv" \
-        --set-default UNO_PATH "${libreoffice.unwrapped}/lib/libreoffice/program/"
-
-      runHook postInstall
-    '';
+    env.CGO_CFLAGS = "-DLOK_HAS_TRIM_MEMORY";
 
     meta = {
-      description = "Python script for interacting with LibreOffice";
-      homepage = "https://github.com/gotenberg/unoconverter";
+      description = "CLI and Go bindings for LibreOfficeKit";
+      homepage = "https://github.com/gotenberg/lok";
       license = lib.licenses.mit;
-      mainProgram = "unoconv";
+      mainProgram = "lok";
     };
   });
 in
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "gotenberg";
-  version = "8.40.0";
+  version = "9.9.2";
 
   outputs = [
     "out"
@@ -74,17 +55,20 @@ buildGo127Module (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-51ylEbKMcLiKP4xZGZ7Nnl9dKiH58VqEEbp7ieSEL58=";
+    hash = "sha256-OqLnbLymIzvuPeNwPOX+kI4EpuesaClvV0EKrKsDcMs=";
   };
 
-  vendorHash = "sha256-u31PCNvwFJagJWUZbaSVxHP4+K68jNMvW+hhAt9r0yQ=";
+  vendorHash = "sha256-AvAiSB61otqcMLGhebnLhFU7N+Gb98Tatz0H58htw5w=";
 
   postPatch = ''
+    # github.com/gotenberg/litho explicitly requires Go 1.27.3
+    substituteInPlace go.mod --replace-fail 'go 1.27.4' 'go 1.27.3'
+
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${finalAttrs.src}#g' {} \;
 
-    if ! grep -q "https://raw.githubusercontent.com/gotenberg/unoconverter/v${unoconverter.version}/unoconv" build/Dockerfile; then
-      unoconverter_version=$(grep -oP 'https://raw\.githubusercontent\.com/gotenberg/unoconverter/v\K[0-9]+\.[0-9]+\.[0-9]+(?=/unoconv)' build/Dockerfile)
-      echo "Our unoconverter version ${unoconverter.version} does not match upstream's version $unoconverter_version"
+    if ! grep -q '^ARG LOK_VERSION=v${lok.version}$' build/Dockerfile; then
+      lok_version=$(sed -n 's/^ARG LOK_VERSION=v//p' build/Dockerfile)
+      echo "Our lok version ${lok.version} does not match upstream's version $lok_version"
       exit 1
     fi
   '';
@@ -94,32 +78,23 @@ buildGo127Module (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/gotenberg/gotenberg/v8/cmd.Version=${finalAttrs.version}"
+    "-X github.com/gotenberg/gotenberg/v9/cmd.Version=${finalAttrs.version}"
   ];
 
   checkInputs = [
     chromium
-    libreoffice
-    pdftk
-    qpdf
-    unoconverter
-    pdfcpu
+    libreoffice-unwrapped
+    lok
     mktemp
-    jre'
   ];
 
   preCheck = ''
-    export CHROMIUM_BIN_PATH=${getExe chromium}
-    export PDFTK_BIN_PATH=${getExe pdftk}
-    export QPDF_BIN_PATH=${getExe qpdf}
-    export UNOCONVERTER_BIN_PATH=${getExe unoconverter}
-    export EXIFTOOL_BIN_PATH=${getExe exiftool}
-    export PDFCPU_BIN_PATH=${getExe pdfcpu}
+    export CHROMIUM_BIN_PATH=${lib.getExe chromium}
     # LibreOffice needs all of these set to work properly
     export LIBREOFFICE_BIN_PATH=${libreoffice'}
+    export LOK_BIN_PATH=${lib.getExe lok}
     export FONTCONFIG_FILE=${fontsConf}
     export HOME=$(mktemp -d)
-    export JAVA_HOME=${jre'}
   '';
 
   # These tests fail with a panic, so disable them.
@@ -140,24 +115,22 @@ buildGo127Module (finalAttrs: {
   preFixup = ''
     wrapProgram $out/bin/gotenberg \
       --set CHROMIUM_HYPHEN_DATA_DIR_PATH "$hyphen" \
-      --set EXIFTOOL_BIN_PATH "${getExe exiftool}" \
-      --set JAVA_HOME "${jre'}" \
-      --set PDFCPU_BIN_PATH "${getExe pdfcpu}" \
-      --set PDFTK_BIN_PATH "${getExe pdftk}" \
-      --set QPDF_BIN_PATH "${getExe qpdf}" \
-      --set UNOCONVERTER_BIN_PATH "${getExe unoconverter}"
+      --set LOK_BIN_PATH "${lib.getExe lok}"
   '';
 
-  passthru.updateScript = nix-update-script { };
-  passthru.tests = {
-    inherit (nixosTests) gotenberg;
+  passthru = {
+    inherit lok;
+    tests = {
+      inherit (nixosTests) gotenberg;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Converts numerous document formats into PDF files";
     mainProgram = "gotenberg";
     homepage = "https://gotenberg.dev";
-    changelog = "https://github.com/gotenberg/gotenberg/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/gotenberg/gotenberg/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ miniharinn ];
   };
