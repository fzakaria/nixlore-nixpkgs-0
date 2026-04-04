From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-client: init at 26.8.1
Date: Sat, 04 Apr 2026 17:42:21 +0000
Message-ID: <506686.patch.bd9fc106bbd1@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686/commits/bd9fc106bbd1b8d62d2682c5113358e510f3a085
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-client/package.nix | 166 ++++++++++++++++++++++
 pkgs/by-name/ac/actual-server/package.nix |   4 +-
 2 files changed, 168 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ac/actual-client/package.nix

diff --git a/pkgs/by-name/ac/actual-client/package.nix b/pkgs/by-name/ac/actual-client/package.nix
new file mode 100644
index 000000000000..61c60768f608
--- /dev/null
+++ b/pkgs/by-name/ac/actual-client/package.nix
@@ -0,0 +1,166 @@
+{
+  lib,
+  actual-server,
+  copyDesktopItems,
+  electron_41,
+  imagemagick,
+  jq,
+  makeDesktopItem,
+  makeWrapper,
+  removeReferencesTo,
+  stdenv,
+}:
+let
+  electron = electron_41;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "actual-client";
+
+  inherit (actual-server)
+    srcs
+    version
+    sourceRoot
+    offlineCache
+    env
+    patches
+    ;
+  inherit (actual-server.offlineCache) missingHashes;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch =
+    actual-server.postPatch
+    +
+    # bash
+    ''
+      cat <<< $(${lib.getExe jq} 'del(.build.beforePack, .build.electronFuses)' packages/desktop-electron/package.json) > packages/desktop-electron/package.json
+    '';
+
+  nativeBuildInputs = actual-server.nativeBuildInputs ++ [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # verify electron version
+    upstreamElectronMajor=$(${lib.getExe jq} -r '.devDependencies.electron | match("[0-9]+").string' packages/desktop-electron/package.json)
+    if [[ "$upstreamElectronMajor" != "${lib.versions.major electron.version}" ]]; then
+      echo "Electron major version mismatch: Actual expects $upstreamElectronMajor, nixpkgs provides ${electron.version}" >&2
+      exit 1
+    fi
+
+    export HOME=$(mktemp -d)
+
+    # lage hashes source files via `git ls-tree HEAD`, so it needs a repo with
+    # at least one commit.
+    git -c init.defaultBranch=main init -q
+    git add -A
+    git -c user.email=nix@localhost -c user.name=nix commit -q --allow-empty -m "snapshot"
+
+    # rebuild better-sqlite3; copied from splayer package
+    # we need to use headers from electron to avoid ABI mismatches.
+    pushd node_modules/better-sqlite3
+    npm run build-release --offline --nodedir="${electron.headers}"
+    rm -rf build/Release/{.deps,obj,obj.target,test_extension.node}
+    find build -type f -exec \
+      ${lib.getExe removeReferencesTo} \
+      -t "${electron.headers}" {} \;
+    popd
+
+    ./bin/package-electron --skip-translations --skip-exe-build
+
+    pushd packages/desktop-electron/
+
+    yarn run electron-builder \
+      --dir \
+      -c.electronDist=${electron.dist} \
+      -c.electronVersion=${electron.version} \
+      -c.mac.identity=null
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # The shared electron package will be used so only install the application resources produced by electron-builder
+    mkdir -p "$out/share/lib/actual/resources"
+    cp -Pr --no-preserve=ownership \
+      packages/desktop-electron/dist/*-unpacked/resources/{app.asar,app.asar.unpacked,extra-resources} \
+      "$out/share/lib/actual/resources/"
+
+    mkdir icons
+    declare -a icon_sizes=(16x16 32x32 48x48 64x64 128x128 256x256 512x512)
+    for size in "''${icon_sizes[@]}"; do
+      ${lib.getExe imagemagick} \
+        -background none \
+        packages/desktop-electron/icons/icon.png \
+        -resize "!$size" \
+        "icons/$size.png"
+      install -D "icons/$size.png" \
+        "$out/share/icons/hicolor/$size/apps/com.actualbudget.actual.png"
+    done
+
+    # We set ELECTRON_FORCE_IS_PACKAGED because Usually electron apps have
+    # a different executable name. Since we use the nixpkgs electron, it thinks
+    # it has no app packaged into it even though we do add the resources for
+    # Actual.
+
+    makeShellWrapper ${lib.getExe electron} "$out/bin/actual" \
+      --add-flags "$out/share/lib/actual/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --set-default ELECTRON_IS_DEV 0 \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --inherit-argv0
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.actualbudget.actual";
+      desktopName = "Actual";
+      exec = "actual %U";
+      terminal = false;
+      type = "Application";
+      icon = "com.actualbudget.actual";
+      startupWMClass = "Actual";
+      comment = "Super fast privacy-focused app for managing your finances";
+      categories = [
+        "Office"
+        "Finance"
+      ];
+      keywords = [
+        "Budget"
+        "Finance"
+        "Money"
+        "Expenses"
+        "Savings"
+      ];
+    })
+  ];
+
+  passthru = {
+    inherit (finalAttrs) offlineCache;
+  };
+
+  meta = {
+    changelog = "https://actualbudget.org/docs/releases";
+    description = "Super fast privacy-focused app for managing your finances";
+    homepage = "https://actualbudget.org/";
+    mainProgram = "actual";
+    license = lib.licenses.mit;
+    # I don't have a GUI Mac, so I am not confident in my ability to support darwin
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = [
+      lib.maintainers.PerchunPak
+    ];
+  };
+})
diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index a38702637924..6cb075ab821e 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Patch all references to `git` to a no-op `true`. This neuter automatic
     # translation update.
-    substituteInPlace bin/package-browser \
+    substituteInPlace bin/package-browser bin/package-electron \
       --replace-fail "git" "true"
 
     # Allow `remove-untranslated-languages` to do its job.
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit (finalAttrs) offlineCache;
+    inherit (finalAttrs) offlineCache env;
     inherit translations;
     tests = nixosTests.actual;
     updateScript = ./update.sh;
