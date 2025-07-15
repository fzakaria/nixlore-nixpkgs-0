From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tabby-terminal: remove let declaration
Date: Tue, 15 Jul 2025 01:02:00 +0000
Message-ID: <425256.patch.633a618c905e@nixpkgs.nixlore.dev>
In-Reply-To: <425256@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256/commits/633a618c905ea8e1050c3a3b63621c24f7fe16c9
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby-terminal/package.nix | 321 +++++++++++----------
 1 file changed, 161 insertions(+), 160 deletions(-)

diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
index cf737b14dc3b..7a278f229dab 100644
--- a/pkgs/by-name/ta/tabby-terminal/package.nix
+++ b/pkgs/by-name/ta/tabby-terminal/package.nix
@@ -25,164 +25,14 @@
 }:
 
 let
-  tabby = rec {
-    pname = "tabby-terminal";
-    version = "1.0.223";
-
-    src = fetchFromGitHub {
-      owner = "Eugeny";
-      repo = "tabby";
-      rev = "v${version}";
-      hash = "sha256-YWqbVrxG3/tOw1ERkoEosVlz6k2eTkcsQnHAtdKpkpE=";
-      leaveDotGit = true;
-    };
-
-    patches = [ ./splice-argv.patch ];
-
-    meta = {
-      description = "A terminal for a more modern age";
-      homepage = "https://tabby.sh";
-      license = lib.licenses.mit;
-      mainProgram = "tabby";
-      maintainers = with lib.maintainers; [ geodic ];
-      platforms = lib.platforms.linux;
-    };
-
-    __darwinAllowLocalNetworking = true;
-
-    desktopItems = [
-      (makeDesktopItem {
-        name = "tabby";
-        desktopName = "Tabby";
-        exec = "tabby %u";
-        comment = "A terminal for a more modern age";
-        icon = "tabby";
-        categories = [
-          "Utility"
-          "TerminalEmulator"
-          "System"
-        ];
-      })
-    ];
-
-    electronPackage = electron_32;
-
-    electronHeaders = fetchurl {
-      url = "https://www.electronjs.org/headers/v${electronPackage.version}/node-v${electronPackage.version}-headers.tar.gz";
-      hash = "sha256-D9j1wSDzartWUfDm2UrZDrgum2X+vV+DpDlKPFCtBbA=";
-    };
-
-    electronHeadersSHA = fetchurl {
-      url = "https://www.electronjs.org/headers/v${electronPackage.version}/SHASUMS256.txt";
-      hash = "sha256-ZnWVCzTwwog4kgeFAZGsM2F2mmebrpXMVMxn/K+LWlU=";
-    };
-
-    buildInputs = [
-      nodejs
-      python3
-      fontconfig
-      electronPackage
-    ];
-
-    nativeBuildInputs = [
-      git
-      yarn
-      patch-package
-      prefetch-yarn-deps
-      fixup-yarn-lock
-      (python3.withPackages (python-pkgs: [
-        python-pkgs.distutils
-        python-pkgs.gyp
-      ]))
-      makeWrapper
-      http-server
-      pkg-config
-      libsecret
-      copyDesktopItems
-      jq
-      moreutils
-    ];
-
-    prePatch = ''
-      jq '.version = "${version}"' app/package.json | sponge app/package.json
-    '';
-
-    configurePhase =
-      ''
-        runHook preConfigure
-
-        export buildDir=$PWD
-
-        git tag ${version}
-      ''
-      # Loop through all the yarn caches and install the deps for the respective package
-      + lib.concatMapStringsSep "\n" (cache: ''
-        cd ${cache.pkg}
-        export HOME=$PWD/yarn_home
-        fixup-yarn-lock yarn.lock
-        yarn config --offline set yarn-offline-mirror ${cache.cache}
-        echo "Installing deps for ${cache.pkg}"
-        yarn install --offline --prefer-offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
-        patch-package
-        patchShebangs node_modules
-        echo "Done!"
-        cd $buildDir
-      '') yarnCaches
-
-      + ''
-        cd $buildDir/node_modules
-      ''
-      # Loop thought the "built in" plugins and link them to the node_modules
-      + lib.concatMapStringsSep "\n" (plugin: ''
-        ln -fs ../${plugin} ${plugin}
-      '') builtinPlugins
-
-      + ''
-        cd $buildDir
-
-        runHook postConfigure
-      '';
-
-    buildPhase =
-      # Start a fake (and completely unnecessary) http-server to let electron-rebuild "download" the headers and hashes
-      ''
-        runHook preBuild
-
-        mkdir -p http-cache/v${electronPackage.version}
-        cp $electronHeaders http-cache/v${electronPackage.version}/node-v${electronPackage.version}-headers.tar.gz
-        cp $electronHeadersSHA http-cache/v${electronPackage.version}/SHASUMS256.txt
-        http-server http-cache &
-      ''
-      # Rebuild all the needed packages using electron-rebuild
-      + lib.concatMapStringsSep "\n" (pkg: ''
-        yarn --offline electron-rebuild -v ${electronPackage.version} -m ${pkg} -f -d "http://localhost:8080"
-      '') rebuildPkgs
-      + ''
-        kill $!
-        yarn build
-
-        runHook postBuild
-      '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share/tabby
-      mkdir -p $out/bin
-      cp -r . $out/share/tabby
-
-      # Tabby needs TABBY_DEV to run manually with electron
-      makeWrapper "${electronPackage}/bin/electron" "$out/bin/tabby" --add-flags "$out/share/tabby/app" --set TABBY_DEV 1
-
-      for iconsize in 16 32 64 128
-      do
-        size=$iconsize"x"$iconsize
-        mkdir -p $out/share/icons/hicolor/$size/apps
-        ln -s $out/share/tabby/build/icons/"$size".png $out/share/icons/hicolor/$size/apps/tabby.png
-      done
-
-      runHook postInstall
-    '';
+  version = "1.0.223" ;
+  
+  src = fetchFromGitHub {
+    owner = "Eugeny";
+    repo = "tabby";
+    rev = "v${version}";
+    hash = "sha256-YWqbVrxG3/tOw1ERkoEosVlz6k2eTkcsQnHAtdKpkpE=";
+    leaveDotGit = true;
   };
 
   builtinPlugins = [
@@ -213,7 +63,7 @@ let
   yarnCaches = map (pkg: {
     inherit pkg;
     cache = fetchYarnDeps {
-      src = lib.removeSuffix "/." (tabby.src + "/" + pkg);
+      src = lib.removeSuffix "/." (src + "/" + pkg);
       hash = pkgHashes.${pkg};
     };
   }) packages;
@@ -227,4 +77,155 @@ let
   ];
 
 in
-stdenv.mkDerivation tabby
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tabby-terminal";
+  version = version;
+  src = src;
+
+  patches = [ ./splice-argv.patch ];
+
+  meta = {
+    description = "A terminal for a more modern age";
+    homepage = "https://tabby.sh";
+    license = lib.licenses.mit;
+    mainProgram = "tabby";
+    maintainers = with lib.maintainers; [ geodic ];
+    platforms = lib.platforms.linux;
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tabby";
+      desktopName = "Tabby";
+      exec = "tabby %u";
+      comment = "A terminal for a more modern age";
+      icon = "tabby";
+      categories = [
+        "Utility"
+        "TerminalEmulator"
+        "System"
+      ];
+    })
+  ];
+
+  electronPackage = electron_32;
+
+  electronHeaders = fetchurl {
+    url = "https://www.electronjs.org/headers/v${finalAttrs.electronPackage.version}/node-v${finalAttrs.electronPackage.version}-headers.tar.gz";
+    hash = "sha256-D9j1wSDzartWUfDm2UrZDrgum2X+vV+DpDlKPFCtBbA=";
+  };
+
+  electronHeadersSHA = fetchurl {
+    url = "https://www.electronjs.org/headers/v${finalAttrs.electronPackage.version}/SHASUMS256.txt";
+    hash = "sha256-ZnWVCzTwwog4kgeFAZGsM2F2mmebrpXMVMxn/K+LWlU=";
+  };
+
+  buildInputs = [
+    nodejs
+    python3
+    fontconfig
+    finalAttrs.electronPackage
+  ];
+
+  nativeBuildInputs = [
+    git
+    yarn
+    patch-package
+    prefetch-yarn-deps
+    fixup-yarn-lock
+    (python3.withPackages (python-pkgs: [
+      python-pkgs.distutils
+      python-pkgs.gyp
+    ]))
+    makeWrapper
+    http-server
+    pkg-config
+    libsecret
+    copyDesktopItems
+    jq
+    moreutils
+  ];
+
+  prePatch = ''
+    jq '.version = "${version}"' app/package.json | sponge app/package.json
+  '';
+
+  configurePhase =
+    ''
+      runHook preConfigure
+
+      export buildDir=$PWD
+
+      git tag ${version}
+    ''
+    # Loop through all the yarn caches and install the deps for the respective package
+    + lib.concatMapStringsSep "\n" (cache: ''
+      cd ${cache.pkg}
+      export HOME=$PWD/yarn_home
+      fixup-yarn-lock yarn.lock
+      yarn config --offline set yarn-offline-mirror ${cache.cache}
+      echo "Installing deps for ${cache.pkg}"
+      yarn install --offline --prefer-offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
+      patch-package
+      patchShebangs node_modules
+      echo "Done!"
+      cd $buildDir
+    '') yarnCaches
+
+    + ''
+      cd $buildDir/node_modules
+    ''
+    # Loop thought the "built in" plugins and link them to the node_modules
+    + lib.concatMapStringsSep "\n" (plugin: ''
+      ln -fs ../${plugin} ${plugin}
+    '') builtinPlugins
+
+    + ''
+      cd $buildDir
+
+      runHook postConfigure
+    '';
+
+  buildPhase =
+    # Start a fake (and completely unnecessary) http-server to let electron-rebuild "download" the headers and hashes
+    ''
+      runHook preBuild
+
+      mkdir -p http-cache/v${finalAttrs.electronPackage.version}
+      cp $electronHeaders http-cache/v${finalAttrs.electronPackage.version}/node-v${finalAttrs.electronPackage.version}-headers.tar.gz
+      cp $electronHeadersSHA http-cache/v${finalAttrs.electronPackage.version}/SHASUMS256.txt
+      http-server http-cache &
+    ''
+    # Rebuild all the needed packages using electron-rebuild
+    + lib.concatMapStringsSep "\n" (pkg: ''
+      yarn --offline electron-rebuild -v ${finalAttrs.electronPackage.version} -m ${pkg} -f -d "http://localhost:8080"
+    '') rebuildPkgs
+    + ''
+      kill $!
+      yarn build
+
+      runHook postBuild
+    '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/tabby
+    mkdir -p $out/bin
+    cp -r . $out/share/tabby
+
+    # Tabby needs TABBY_DEV to run manually with electron
+    makeWrapper "${finalAttrs.electronPackage}/bin/electron" "$out/bin/tabby" --add-flags "$out/share/tabby/app" --set TABBY_DEV 1
+
+    for iconsize in 16 32 64 128
+    do
+      size=$iconsize"x"$iconsize
+      mkdir -p $out/share/icons/hicolor/$size/apps
+      ln -s $out/share/tabby/build/icons/"$size".png $out/share/icons/hicolor/$size/apps/tabby.png
+    done
+
+    runHook postInstall
+  '';
+})
