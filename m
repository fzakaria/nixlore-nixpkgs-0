From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tabby-terminal: init at 1.0.233
Date: Tue, 15 Jul 2025 01:01:58 +0000
Message-ID: <425256.patch.46f0afaa6306@nixpkgs.nixlore.dev>
In-Reply-To: <425256@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256/commits/46f0afaa6306f736a7ec80f80195ecbd8de74318
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   3 +
 pkgs/by-name/ta/tabby-terminal/package.nix    | 230 ++++++++++++++++++
 .../by-name/ta/tabby-terminal/pkg-hashes.json |  18 ++
 .../ta/tabby-terminal/splice-argv.patch       |  17 ++
 4 files changed, 268 insertions(+)
 create mode 100644 pkgs/by-name/ta/tabby-terminal/package.nix
 create mode 100644 pkgs/by-name/ta/tabby-terminal/pkg-hashes.json
 create mode 100644 pkgs/by-name/ta/tabby-terminal/splice-argv.patch

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ea72486c0273..6061f6682b30 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -17,10 +17,13 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
+
 - [Chrysalis](https://github.com/keyboardio/Chrysalis), a graphical configurator for Kaleidoscope-powered keyboards. Available as [programs.chrysalis](#opt-programs.chrysalis.enable).
 
 - [Pi-hole](https://pi-hole.net/), a DNS sinkhole for advertisements based on Dnsmasq. Available as [services.pihole-ftl](#opt-services.pihole-ftl.enable), and [services.pihole-web](#opt-services.pihole-web.enable) for the web GUI and API.
 
+- [Tabby](https://tabby.sh), a terminal for a more modern age.
+
 - [Fediwall](https://fediwall.social), a web application for live displaying toots from mastodon, inspired by mastowall. Available as [services.fediwall](#opt-services.fediwall.enable).
 
 - [FileBrowser](https://filebrowser.org/), a web application for managing and sharing files. Available as [services.filebrowser](#opt-services.filebrowser.enable).
diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
new file mode 100644
index 000000000000..cf737b14dc3b
--- /dev/null
+++ b/pkgs/by-name/ta/tabby-terminal/package.nix
@@ -0,0 +1,230 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  fetchYarnDeps,
+  nodejs,
+  yarn,
+  git,
+  patch-package,
+  electron_32,
+  prefetch-yarn-deps,
+  fixup-yarn-lock,
+  python3,
+  makeWrapper,
+  http-server,
+  fontconfig,
+  pkg-config,
+  libsecret,
+  makeDesktopItem,
+  copyDesktopItems,
+  jq,
+  moreutils,
+  applyPatches,
+}:
+
+let
+  tabby = rec {
+    pname = "tabby-terminal";
+    version = "1.0.223";
+
+    src = fetchFromGitHub {
+      owner = "Eugeny";
+      repo = "tabby";
+      rev = "v${version}";
+      hash = "sha256-YWqbVrxG3/tOw1ERkoEosVlz6k2eTkcsQnHAtdKpkpE=";
+      leaveDotGit = true;
+    };
+
+    patches = [ ./splice-argv.patch ];
+
+    meta = {
+      description = "A terminal for a more modern age";
+      homepage = "https://tabby.sh";
+      license = lib.licenses.mit;
+      mainProgram = "tabby";
+      maintainers = with lib.maintainers; [ geodic ];
+      platforms = lib.platforms.linux;
+    };
+
+    __darwinAllowLocalNetworking = true;
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "tabby";
+        desktopName = "Tabby";
+        exec = "tabby %u";
+        comment = "A terminal for a more modern age";
+        icon = "tabby";
+        categories = [
+          "Utility"
+          "TerminalEmulator"
+          "System"
+        ];
+      })
+    ];
+
+    electronPackage = electron_32;
+
+    electronHeaders = fetchurl {
+      url = "https://www.electronjs.org/headers/v${electronPackage.version}/node-v${electronPackage.version}-headers.tar.gz";
+      hash = "sha256-D9j1wSDzartWUfDm2UrZDrgum2X+vV+DpDlKPFCtBbA=";
+    };
+
+    electronHeadersSHA = fetchurl {
+      url = "https://www.electronjs.org/headers/v${electronPackage.version}/SHASUMS256.txt";
+      hash = "sha256-ZnWVCzTwwog4kgeFAZGsM2F2mmebrpXMVMxn/K+LWlU=";
+    };
+
+    buildInputs = [
+      nodejs
+      python3
+      fontconfig
+      electronPackage
+    ];
+
+    nativeBuildInputs = [
+      git
+      yarn
+      patch-package
+      prefetch-yarn-deps
+      fixup-yarn-lock
+      (python3.withPackages (python-pkgs: [
+        python-pkgs.distutils
+        python-pkgs.gyp
+      ]))
+      makeWrapper
+      http-server
+      pkg-config
+      libsecret
+      copyDesktopItems
+      jq
+      moreutils
+    ];
+
+    prePatch = ''
+      jq '.version = "${version}"' app/package.json | sponge app/package.json
+    '';
+
+    configurePhase =
+      ''
+        runHook preConfigure
+
+        export buildDir=$PWD
+
+        git tag ${version}
+      ''
+      # Loop through all the yarn caches and install the deps for the respective package
+      + lib.concatMapStringsSep "\n" (cache: ''
+        cd ${cache.pkg}
+        export HOME=$PWD/yarn_home
+        fixup-yarn-lock yarn.lock
+        yarn config --offline set yarn-offline-mirror ${cache.cache}
+        echo "Installing deps for ${cache.pkg}"
+        yarn install --offline --prefer-offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
+        patch-package
+        patchShebangs node_modules
+        echo "Done!"
+        cd $buildDir
+      '') yarnCaches
+
+      + ''
+        cd $buildDir/node_modules
+      ''
+      # Loop thought the "built in" plugins and link them to the node_modules
+      + lib.concatMapStringsSep "\n" (plugin: ''
+        ln -fs ../${plugin} ${plugin}
+      '') builtinPlugins
+
+      + ''
+        cd $buildDir
+
+        runHook postConfigure
+      '';
+
+    buildPhase =
+      # Start a fake (and completely unnecessary) http-server to let electron-rebuild "download" the headers and hashes
+      ''
+        runHook preBuild
+
+        mkdir -p http-cache/v${electronPackage.version}
+        cp $electronHeaders http-cache/v${electronPackage.version}/node-v${electronPackage.version}-headers.tar.gz
+        cp $electronHeadersSHA http-cache/v${electronPackage.version}/SHASUMS256.txt
+        http-server http-cache &
+      ''
+      # Rebuild all the needed packages using electron-rebuild
+      + lib.concatMapStringsSep "\n" (pkg: ''
+        yarn --offline electron-rebuild -v ${electronPackage.version} -m ${pkg} -f -d "http://localhost:8080"
+      '') rebuildPkgs
+      + ''
+        kill $!
+        yarn build
+
+        runHook postBuild
+      '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/tabby
+      mkdir -p $out/bin
+      cp -r . $out/share/tabby
+
+      # Tabby needs TABBY_DEV to run manually with electron
+      makeWrapper "${electronPackage}/bin/electron" "$out/bin/tabby" --add-flags "$out/share/tabby/app" --set TABBY_DEV 1
+
+      for iconsize in 16 32 64 128
+      do
+        size=$iconsize"x"$iconsize
+        mkdir -p $out/share/icons/hicolor/$size/apps
+        ln -s $out/share/tabby/build/icons/"$size".png $out/share/icons/hicolor/$size/apps/tabby.png
+      done
+
+      runHook postInstall
+    '';
+  };
+
+  builtinPlugins = [
+    "tabby-core"
+    "tabby-settings"
+    "tabby-terminal"
+    "tabby-web"
+    "tabby-community-color-schemes"
+    "tabby-ssh"
+    "tabby-serial"
+    "tabby-telnet"
+    "tabby-local"
+    "tabby-electron"
+    "tabby-plugin-manager"
+    "tabby-linkifier"
+  ];
+
+  packages = builtinPlugins ++ [
+    "."
+    "app"
+    "web"
+    "tabby-web-demo"
+  ];
+
+  pkgHashes = lib.importJSON ./pkg-hashes.json;
+
+  # Loop through all the packages and create a yarn cache for them
+  yarnCaches = map (pkg: {
+    inherit pkg;
+    cache = fetchYarnDeps {
+      src = lib.removeSuffix "/." (tabby.src + "/" + pkg);
+      hash = pkgHashes.${pkg};
+    };
+  }) packages;
+
+  rebuildPkgs = [
+    "app"
+    "tabby-core"
+    "tabby-local"
+    "tabby-ssh"
+    "tabby-terminal"
+  ];
+
+in
+stdenv.mkDerivation tabby
diff --git a/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json b/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json
new file mode 100644
index 000000000000..df16335d72ec
--- /dev/null
+++ b/pkgs/by-name/ta/tabby-terminal/pkg-hashes.json
@@ -0,0 +1,18 @@
+{
+  ".": "sha256-w0vdE7PSvN8EhkuB0zc9v03clLbo13XFcJ+T9Nl1GHs=",
+  "app": "sha256-34OVqPdlG+sk1Rt8T9pEAgBXTP9LtwghrqeP/zMqRls=",
+  "web": "sha256-kdER/yB8O7gfWnLZ/rNl4ha1eNnypcVmS1L7RrFCn0Q=",
+  "tabby-core": "sha256-Z42TZeE0z96ZRtIFIgGbQyv8gtGY/Llya/Dhs8JtuWo=",
+  "tabby-local": "sha256-GmVoeKxF8Sj55fDPN4GhwGVXoktdiwF3EFYTJHGO/NQ=",
+  "tabby-settings": "sha256-7t9mXsMqU892fLHyHmivgDxECSVn8KgRNAz9E2nKC/I=",
+  "tabby-electron": "sha256-h5HIu1FCbPsQIijhto3LdpLD2FnRmalqPq4/sjU9EOM=",
+  "tabby-web-demo": "sha256-i8UoUMb5m+rf/73eKPm2S0v6cs8qSqy6lRjnZ6GoO/k=",
+  "tabby-linkifier": "sha256-78wgw6BbN/GtRMYeJF9svn9hn82bTZj4+8TXf/rAC64=",
+  "tabby-web": "sha256-ErhWM0jiVK4PBosBz4IHi1xiemAzRuk/EE8ntyhO2PE=",
+  "tabby-telnet": "sha256-J8nBBUxwTdigcdohEF6dw8+EHRBUm8O1SLM9oDB3VaA=",
+  "tabby-ssh": "sha256-GJP0KyDCLQ9MszCJcm4851g07fnZCN0svpPgnVjXjgY=",
+  "tabby-community-color-schemes": "sha256-oZgyP0hTU9bxszOVg3Bmiu6yos2d2Inc1Do8To4z8GQ=",
+  "tabby-plugin-manager": "sha256-CrgsIGg834A+WQh7o07Quv+SSFqYxPMugZsSOHCrdPU=",
+  "tabby-serial": "sha256-sg/CJnlkUcohFgmY6xGE79WG5mmx9jh196mb8iVCk6g=",
+  "tabby-terminal": "sha256-LS30V7iqLI0sEm3xlnMFtMnIxhALOMjQ148+zR0NyqU="
+}
diff --git a/pkgs/by-name/ta/tabby-terminal/splice-argv.patch b/pkgs/by-name/ta/tabby-terminal/splice-argv.patch
new file mode 100644
index 000000000000..f850cb1177d2
--- /dev/null
+++ b/pkgs/by-name/ta/tabby-terminal/splice-argv.patch
@@ -0,0 +1,17 @@
+diff --git a/app/lib/cli.ts b/app/lib/cli.ts
+index 03213dd8..2ff31389 100644
+--- a/app/lib/cli.ts
++++ b/app/lib/cli.ts
+@@ -1,9 +1,9 @@
+ import { app } from 'electron'
+ 
+ export function parseArgs (argv: string[], cwd: string): any {
+-    if (argv[0].includes('node')) {
+-        argv = argv.slice(1)
+-    }
++
++    // This is because we are running with electron
++    argv = argv.slice(1)
+ 
+     return require('yargs/yargs')(argv.slice(1))
+         .usage('tabby [command] [arguments]')
