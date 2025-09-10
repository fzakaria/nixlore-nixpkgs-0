From: "ssoss" <skyler.soss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browsertrix-crawler: init at 1.12.4
Date: Wed, 10 Sep 2025 21:55:43 +0000
Message-ID: <441904.patch.d6fa94697cca@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904/commits/d6fa94697cca9386c831aac7d89e0866d0afbbc6
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Browsertrix-crawler is a high-fidelity web archiving crawler.
---
 .../br/browsertrix-crawler/package.nix        | 155 ++++++++++++++++++
 .../replace-default-path.patch                |  15 ++
 2 files changed, 170 insertions(+)
 create mode 100644 pkgs/by-name/br/browsertrix-crawler/package.nix
 create mode 100644 pkgs/by-name/br/browsertrix-crawler/replace-default-path.patch

diff --git a/pkgs/by-name/br/browsertrix-crawler/package.nix b/pkgs/by-name/br/browsertrix-crawler/package.nix
new file mode 100644
index 000000000000..2745262d3834
--- /dev/null
+++ b/pkgs/by-name/br/browsertrix-crawler/package.nix
@@ -0,0 +1,155 @@
+{
+  fetchFromGitHub,
+  fetchYarnDeps,
+  fetchurl,
+  google-chrome,
+  jq,
+  lib,
+  makeWrapper,
+  node-gyp,
+  nodejs,
+  pkg-config,
+  python3,
+  redis,
+  socat,
+  stdenv,
+  stevenblack-blocklist,
+  versionCheckHook,
+  vips,
+  x11vnc,
+  xvfb,
+  yarnBuildHook,
+  yarnConfigHook,
+  ...
+}:
+let
+  version = "1.12.4";
+
+  replayWebPage-version = "2.4.3";
+  replayWebPage-ui = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/replaywebpage@${replayWebPage-version}/ui.js";
+    hash = "sha256-Ay8T7LW11OKRbAaEkZrjU4c8QVjbpfzol1gtnhjkMuE=";
+  };
+  replayWebPage-sw = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/replaywebpage@${replayWebPage-version}/sw.js";
+    hash = "sha256-pGM9gApE2H52Kp1Lfdynwm1bXgDo0O1akS6MBwqdkPA=";
+  };
+  replayWebPage-adblock = fetchurl {
+    url = "https://cdn.jsdelivr.net/npm/replaywebpage@${replayWebPage-version}/adblock/adblock.gz";
+    hash = "sha256-mWm1egyxahV9D60AB5+XIAU8Cf1UmNw4pyKfKhmMIZg=";
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "browsertrix-crawler";
+  inherit version;
+  src = fetchFromGitHub {
+    owner = "webrecorder";
+    repo = "browsertrix-crawler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eHcn9XA35GFWNv3L5bF34ltjcSSut0henjWQ1vrHLhU=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-jqXSCbFf8SGUE11Ed8JhPbGUGDUgjFyMfbH1goLq1XY=";
+  };
+
+  __structuredAttrs = true;
+
+  doCheck = true;
+
+  env.yarnBuildScript = "tsc";
+  env.PUPPETEER_SKIP_CHROMIUM_DOWNLOAD = true;
+  env.SHARP_FORCE_GLOBAL_LIBVIPS = 1;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs
+    node-gyp
+    makeWrapper
+    pkg-config
+    python3
+    versionCheckHook
+  ];
+
+  buildInputs = [
+    vips
+  ];
+
+  patches = [
+    ./replace-default-path.patch
+  ];
+
+  preBuild = ''
+    mkdir -p $HOME/.node-gyp/${nodejs.version}
+    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
+    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
+    export npm_config_nodedir=${nodejs}
+
+    pkg-config --modversion vips-cpp
+    (cd node_modules/sharp && yarn --offline run install)
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/{bin,lib/node_modules/browsertrix-crawler/html/rwp}
+
+    cp -rv ./* $out/lib/node_modules/browsertrix-crawler/
+
+    cp ${replayWebPage-ui} $out/lib/node_modules/browsertrix-crawler/html/rwp/ui.js
+    cp ${replayWebPage-sw} $out/lib/node_modules/browsertrix-crawler/html/rwp/sw.js
+    cp ${replayWebPage-adblock} $out/lib/node_modules/browsertrix-crawler/html/rwp/adblock.gz
+    grep '^0\.0\.0\.0 ' ${stevenblack-blocklist}/hosts \
+      | awk '{ print $2; }' \
+      | grep -v '0\.0\.0\.0\( \|$\)' \
+      | ${lib.getExe jq} --raw-input --slurp 'split("\n")' \
+        > $out/lib/node_modules/browsertrix-crawler/ad-hosts.json
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/browsertrix-crawl \
+      --add-flag --experimental-global-webcrypto \
+      --add-flag $out/lib/node_modules/browsertrix-crawler/dist/main.js \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          redis
+          xvfb
+        ]
+      } \
+      --set BROWSER_BIN ${lib.getExe google-chrome} \
+      --set BROWSER_VERSION ${google-chrome.version} \
+      --set-default GEOMETRY "1360x1020x16" \
+      --set-default VNC_PASS "vncpassw0rd!" \
+      --set-default DETACHED_CHILD_PROC "1"
+
+    ln -s $out/bin/browsertrix-crawl $out/bin/browsertrix-qa
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/browsertrix-create-login-profile \
+      --add-flag $out/lib/node_modules/browsertrix-crawler/dist/create-login-profile.js \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          socat
+          x11vnc
+          xvfb
+        ]
+      } \
+      --set BROWSER_BIN ${lib.getExe google-chrome} \
+      --set BROWSER_VERSION ${google-chrome.version} \
+      --set-default GEOMETRY "1360x1020x16" \
+      --set-default VNC_PASS "vncpassw0rd!" \
+      --set-default DETACHED_CHILD_PROC "1"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Browser-based crawling system";
+    homepage = "https://crawler.docs.browsertrix.com";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "browsertrix-crawl";
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
diff --git a/pkgs/by-name/br/browsertrix-crawler/replace-default-path.patch b/pkgs/by-name/br/browsertrix-crawler/replace-default-path.patch
new file mode 100644
index 000000000000..ff5d67f41db2
--- /dev/null
+++ b/pkgs/by-name/br/browsertrix-crawler/replace-default-path.patch
@@ -0,0 +1,15 @@
+index 07aba7c..5cfd3ef 100755
+--- a/src/create-login-profile.ts
++++ b/src/create-login-profile.ts
+@@ -60,9 +60,9 @@ function initArgs() {
+
+       filename: {
+         describe:
+-          "The filename for the profile tarball, stored within /crawls/profiles if absolute path not provided",
++          "The filename for the profile tarball, stored within ./profiles if absolute path not provided",
+         type: "string",
+-        default: "/crawls/profiles/profile.tar.gz",
++        default: "./profiles/profile.tar.gz",
+       },
+
+       debugScreenshot: {
