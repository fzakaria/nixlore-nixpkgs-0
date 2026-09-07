From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: 2026.6.33 -> 2026.9.2
Date: Mon, 07 Sep 2026 20:54:45 +0000
Message-ID: <561027.patch.7c6e462032fd@nixpkgs.nixlore.dev>
In-Reply-To: <561027@nixpkgs.nixlore.dev>
References: <561027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561027/commits/7c6e462032fd06680de5c56e44694d8a53677e21
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update OpenClaw to the current stable release and follow its pnpm 12 and Node
24 engine requirements. Use the lock-matched rolldown binding, preserve the
integrated build pipeline, install runtime workspaces, and seed Matrix crypto
artifacts so lifecycle installation remains offline.

Retain OpenClaw's locked GitHub Copilot launcher and host platform payload now
that source-built pnpm 12 fetches the complete optional dependency graph. Add
the Linux webview runtime closure, provide the exact libxdo.so.3 ABI through a
package-local xdotool compatibility build, and keep each locked Linux, musl,
and Darwin Copilot SEA executable out of the strip hook because stripping
corrupts its embedded payload.

Keep the mixed MIT/unfree metadata and restricted native platform list from the
original update. This does not resolve the separate legal-review questions
around Nix fixups of bundled Claude and Copilot software.

Assisted-by: Pi (GPT-5.6 Sol)
Assisted-by: Pi (GPT-6 Astra; prior packaging research)
---
 pkgs/by-name/op/openclaw/package.nix | 165 ++++++++++++++++++++++-----
 pkgs/by-name/op/openclaw/update.sh   |   1 +
 2 files changed, 138 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 5311c50cb236..341908fcef98 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -1,20 +1,76 @@
 {
   lib,
   stdenvNoCC,
+  stdenv,
   buildPackages,
   fetchFromGitHub,
+  fetchurl,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_11,
-  nodejs-slim_22,
+  pnpm_12,
+  nodejs-slim_24,
   makeWrapper,
   versionCheckHook,
-  rolldown,
+  autoPatchelfHook,
   installShellFiles,
-  version ? "2026.6.33",
+  ncurses,
+  libx11,
+  libxi,
+  libxkbcommon,
+  gtk3,
+  webkitgtk_4_1,
+  libsoup_3,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  wayland,
+  dbus,
+  xdotool,
+  version ? "2026.9.2",
 }:
 let
-  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
+  pnpm = pnpm_12.override { nodejs-slim = nodejs-slim_24; };
+
+  # Downgrade xdotool locally to version 3: Copilot's bundled webview
+  # needs libxdo.so.3, while nixpkgs' xdotool 4 provides libxdo.so.4.
+  xdotoolCompat = xdotool.overrideAttrs {
+    version = "3.20211022.1";
+    src = fetchFromGitHub {
+      owner = "jordansissel";
+      repo = "xdotool";
+      tag = "v3.20211022.1";
+      hash = "sha256-XFiaiHHtUSNFw+xhUR29+2RUHOa+Eyj1HHfjCUjwd9k=";
+    };
+  };
+
+  matrixCryptoFilename =
+    {
+      "x86_64-linux" =
+        if stdenvNoCC.hostPlatform.isMusl then
+          "matrix-sdk-crypto.linux-x64-musl.node"
+        else
+          "matrix-sdk-crypto.linux-x64-gnu.node";
+      "aarch64-linux" =
+        assert
+          !stdenvNoCC.hostPlatform.isMusl || throw "openclaw: Matrix crypto does not support aarch64-musl";
+        "matrix-sdk-crypto.linux-arm64-gnu.node";
+      "x86_64-darwin" = "matrix-sdk-crypto.darwin-x64.node";
+      "aarch64-darwin" = "matrix-sdk-crypto.darwin-arm64.node";
+    }
+    .${stdenvNoCC.hostPlatform.system};
+
+  matrixCrypto = fetchurl {
+    url = "https://github.com/matrix-org/matrix-rust-sdk-crypto-nodejs/releases/download/v0.6.6/${matrixCryptoFilename}";
+    hash =
+      {
+        "matrix-sdk-crypto.linux-x64-gnu.node" = "sha256-rrIQKaxrspzQZJP2exmlp1s9A3Ghq0Uv5Z94JJNQ8Pc=";
+        "matrix-sdk-crypto.linux-x64-musl.node" = "sha256-41fCtYgB5Il0zavQ+3bvLMeXLIRcQbtQGRoNbqA2O8o=";
+        "matrix-sdk-crypto.linux-arm64-gnu.node" = "sha256-xDw0fzl4buny0Rta4wiNGCwagWNvK2jcIpf+Zxa+KJE=";
+        "matrix-sdk-crypto.darwin-x64.node" = "sha256-SiKjUemIue0ekGILNHTldjJc5Sh/YjNRtrLpz68HjCw=";
+        "matrix-sdk-crypto.darwin-arm64.node" = "sha256-mdx9kKqDDZttlrzaI1ic4Pty0Q+E7ER8nSQZN/7obZ8=";
+      }
+      .${matrixCryptoFilename};
+  };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openclaw";
@@ -24,45 +80,84 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OdH5olBLDGQYCtR2ElbzcQ2+Hgy3cZDixkIwmSPh9Xw=";
+    hash = "sha256-VRY5aJDmctoblL9hPb//Y3H1+1zWoKa0sbApdHu4saY=";
   };
 
-  pnpmDepsHash = "sha256-eVyR8SVp0SyjflFomvgn9dgAqvXIUgjCYc5NICxxIg8=";
+  pnpmDepsHash = "sha256-SshG3GKE5tvvcZzxxXdZSqArfEmKMjJb3HMoQ9PEhyA=";
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
     inherit pnpm;
+    prePnpmInstall = ''
+      pnpm config set fetch-retries 5
+      pnpm config set fetch-timeout 1200000
+      pnpm config set network-concurrency 8
+    '';
     fetcherVersion = 4;
     hash = finalAttrs.pnpmDepsHash;
   };
 
-  buildInputs = [ rolldown ];
+  pnpmInstallFlags = lib.optionals stdenv.hostPlatform.isLinux [
+    "--libc=${if stdenvNoCC.hostPlatform.isMusl then "musl" else "glibc"}"
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    ncurses
+    libx11
+    libxi
+    libxkbcommon
+    gtk3
+    webkitgtk_4_1
+    libsoup_3
+    cairo
+    gdk-pixbuf
+    glib
+    wayland
+    dbus
+    xdotoolCompat
+  ];
 
   nativeBuildInputs = [
     pnpmConfigHook
     pnpm
-    nodejs-slim_22
+    nodejs-slim_24
     makeWrapper
     installShellFiles
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+
+  # Stripping the bundled Node SEA executable corrupts its embedded payload.
+  stripExclude = [
+    "lib/openclaw/node_modules/.pnpm/@github+copilot-*/node_modules/@github/copilot-*/copilot"
   ];
 
+  # Koffi ships both libc variants in one platform package. Keep only the
+  # host variant so autoPatchelf does not inspect an incompatible binary.
   buildPhase = ''
     runHook preBuild
 
-    pnpm install --frozen-lockfile
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      koffiCpu=${if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x64"}
+      koffiLibcDir=${if stdenvNoCC.hostPlatform.isMusl then "linux" else "musl"}_$koffiCpu
+      rm -rf node_modules/.pnpm/@koromix+koffi-linux-*@*/node_modules/@koromix/koffi-linux-*/$koffiLibcDir
+    ''}
+
+    for matrixCryptoDir in node_modules/.pnpm/@matrix-org+matrix-sdk-crypto-nodejs@0.6.6*/node_modules/@matrix-org/matrix-sdk-crypto-nodejs; do
+      install -m644 ${matrixCrypto} "$matrixCryptoDir/${matrixCryptoFilename}"
+      printf 0.6.6 > "$matrixCryptoDir/${matrixCryptoFilename}.version"
+    done
 
-    # Replace pnpm-installed rolldown with the Nix-built version
-    rm -rf node_modules/rolldown node_modules/@rolldown/pluginutils
-    mkdir -p node_modules/@rolldown node_modules/.pnpm/node_modules/@rolldown
-    cp -r ${rolldown}/lib/node_modules/rolldown node_modules/rolldown
-    cp -r ${rolldown}/lib/node_modules/@rolldown/pluginutils node_modules/@rolldown/pluginutils
-    cp -r ${rolldown}/lib/node_modules/rolldown node_modules/.pnpm/node_modules/rolldown
-    cp -r ${rolldown}/lib/node_modules/@rolldown/pluginutils node_modules/.pnpm/node_modules/@rolldown/pluginutils
-    chmod -R u+w node_modules/rolldown node_modules/@rolldown/pluginutils \
-      node_modules/.pnpm/node_modules/rolldown node_modules/.pnpm/node_modules/@rolldown/pluginutils
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      autoPatchelf node_modules
+    ''}
 
-    pnpm build
-    pnpm ui:build
+    pnpm install --offline --frozen-lockfile ${lib.escapeShellArgs finalAttrs.pnpmInstallFlags}
+    OPENCLAW_TSDOWN_MAX_OLD_SPACE_MB=8192 pnpm build
 
     runHook postBuild
   '';
@@ -73,13 +168,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libdir=$out/lib/openclaw
     mkdir -p $libdir $out/bin
 
-
-    cp --reflink=auto -r package.json dist node_modules $libdir/
+    cp --reflink=auto -r package.json dist node_modules packages $libdir/
     cp --reflink=auto -r docs skills patches extensions qa $libdir/
     mkdir -p $libdir/src
     cp --reflink=auto -r src/agents $libdir/src/
 
-    rm -f $libdir/node_modules/.pnpm/node_modules/clawdbot \
+    rm -f $libdir/node_modules/.pnpm/node_modules/@openclaw/example-ai-chat \
+      $libdir/node_modules/.pnpm/node_modules/clawdbot \
       $libdir/node_modules/.pnpm/node_modules/moltbot \
       $libdir/node_modules/.pnpm/node_modules/openclaw-control-ui
 
@@ -88,7 +183,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Remove symlinks pointing back to the build sandbox
     find $libdir/dist/extensions -type l -lname "$NIX_BUILD_TOP/*" -delete
 
-    makeWrapper ${lib.getExe nodejs-slim_22} $out/bin/openclaw \
+    makeWrapper ${lib.getExe nodejs-slim_24} $out/bin/openclaw \
       --add-flags "$libdir/dist/index.js" \
       --set NODE_PATH "$libdir/node_modules"
     ln -s $out/bin/openclaw $out/bin/moltbot
@@ -129,14 +224,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
     homepage = "https://openclaw.ai";
     changelog = "https://github.com/openclaw/openclaw/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    # This output bundles the separately licensed Claude SDK/runtime
+    # alongside OpenClaw's MIT-licensed code.
+    # It also bundles the separately licensed GitHub Copilot CLI/runtime.
+    license = with lib.licenses; [
+      mit
+      unfree
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
     mainProgram = "openclaw";
     maintainers = with lib.maintainers; [
       chrisportela
       mkg20001
       nikhilmaddirala
     ];
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
     knownVulnerabilities = [
       "Project uses LLMs to parse untrusted content, making it vulnerable to prompt injection, while having full access to system by default."
     ];
diff --git a/pkgs/by-name/op/openclaw/update.sh b/pkgs/by-name/op/openclaw/update.sh
index 8075ad23540a..f63f76eb512e 100755
--- a/pkgs/by-name/op/openclaw/update.sh
+++ b/pkgs/by-name/op/openclaw/update.sh
@@ -5,4 +5,5 @@
 set -euo pipefail
 
 export NIXPKGS_ALLOW_INSECURE=1 # package has knownVulnerabilities
+export NIXPKGS_ALLOW_UNFREE=1 # package includes unfree dependencies
 nix-update "$UPDATE_NIX_ATTR_PATH"
