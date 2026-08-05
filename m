From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] quarto: support aarch64-linux and aarch64-darwin
Date: Wed, 05 Aug 2026 18:28:18 +0000
Message-ID: <549623.patch.7e4a7735f89d@nixpkgs.nixlore.dev>
In-Reply-To: <549623@nixpkgs.nixlore.dev>
References: <549623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549623/commits/7e4a7735f89d2760aa3b265ed6648e6378de68ce
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms was lib.platforms.all while src hardcoded quarto-${version}-linux-amd64.tar.gz, so
every non-x86_64-linux system fetched an x86-64 Linux tarball. Upstream ships linux-amd64,
linux-arm64 and a universal macos asset for every release.

passthru.sources follows the pattern in pkgs/by-name/bu/bun/package.nix so update-source-version
--source-key keeps working, and meta.platforms is now derived from its attribute names.
x86_64-darwin is omitted because nixpkgs 26.11 dropped it (pkgs/top-level/default.nix:82).

The macos asset unpacks flat rather than into a versioned directory, hence the conditional
sourceRoot.

Validation: `nix-instantiate --eval --strict -A quarto.meta.platforms`, `quarto.src.url` and
`quarto.sourceRoot` evaluated for each of x86_64-linux, aarch64-linux and aarch64-darwin;
`nix-build -A quarto` on x86_64-linux.
---
 pkgs/by-name/qu/quarto/package.nix | 52 +++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index 36be9fee9e47..3bf08992145b 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -41,10 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "quarto";
   version = "1.10.18";
 
-  src = fetchurl {
-    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
-    hash = "sha256-r60HG1vSLALy0wBpV0MYnTZQ4FN6Uwc+ZUtjDP8rDHM=";
-  };
+  src =
+    finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  # the macOS tarball unpacks flat instead of into a versioned directory
+  sourceRoot = if stdenv.hostPlatform.isDarwin then "." else "quarto-${finalAttrs.version}";
 
   nativeBuildInputs = [
     makeWrapper
@@ -82,17 +84,35 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    quarto-check =
-      runCommand "quarto-check"
-        {
-          nativeBuildInputs = [ which ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ sysctl ];
-        }
-        ''
-          export HOME="$(mktemp -d)"
-          ${quarto}/bin/quarto check
-          touch $out
-        '';
+  passthru = {
+    sources = {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";
+        hash = "sha256-r60HG1vSLALy0wBpV0MYnTZQ4FN6Uwc+ZUtjDP8rDHM=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-arm64.tar.gz";
+        hash = "sha256-9qB99o4lMwtd809l099mvKYFrM47gwxZOljpGITUz2w=";
+      };
+      # the macOS asset is a universal binary carrying both architectures
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-macos.tar.gz";
+        hash = "sha256-3danGp4ESKsV+2VbxYnhHLZYmiSOw1zNf39EE3UxaI4=";
+      };
+    };
+
+    tests = {
+      quarto-check =
+        runCommand "quarto-check"
+          {
+            nativeBuildInputs = [ which ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ sysctl ];
+          }
+          ''
+            export HOME="$(mktemp -d)"
+            ${quarto}/bin/quarto check
+            touch $out
+          '';
+    };
   };
 
   meta = {
@@ -109,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
       minijackson
       mrtarantoga
     ];
-    platforms = lib.platforms.all;
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [
       binaryNativeCode
       binaryBytecode
