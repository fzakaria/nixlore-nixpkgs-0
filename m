From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiri: remove pnpm patch
Date: Mon, 14 Sep 2026 16:00:27 +0000
Message-ID: <563266.patch.6eca852b5b62@nixpkgs.nixlore.dev>
In-Reply-To: <563266@nixpkgs.nixlore.dev>
References: <563266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563266/commits/6eca852b5b62e531cf09a702526b2162b9d6c029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0eea6e216dc72f6d10918895c4b401695696143c)
---
 pkgs/by-name/ch/chiri/package.nix | 197 ++++++++++++++----------------
 1 file changed, 91 insertions(+), 106 deletions(-)

diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
index 50d10beedcb0..f43a53d8ba03 100644
--- a/pkgs/by-name/ch/chiri/package.nix
+++ b/pkgs/by-name/ch/chiri/package.nix
@@ -22,122 +22,107 @@
   webkitgtk_4_1,
 }:
 
-rustPlatform.buildRustPackage (
-  finalAttrs:
-  let
-    # on macOS, Node.js worker threads default to `trackUnmanagedFds: true`
-    # when used with pnpm's graceful-fs EAGAIN retry loop, this causes file descriptor
-    # churn that leads to a crash during cleanup (presenting as `Killed: 9` / SIGKILL)
-    # within the Nix sandbox. so we just disable `trackUnmanagedFds` to prevent this
-    # see: https://github.com/NixOS/nixpkgs/issues/525627
-    pnpm-patched = pnpm_11.overrideAttrs (old: {
-      postPatch = (old.postPatch or "") + ''
-        substituteInPlace dist/pnpm.mjs \
-          --replace-fail \
-            'resourceLimits: this._workerResourceLimits' \
-            'resourceLimits: this._workerResourceLimits, trackUnmanagedFds: false'
-      '';
-    });
-  in
-  {
-    pname = "chiri";
-    version = "1.0.0";
+let
+  pnpm = pnpm_11;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "chiri";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "chiriapp";
+    repo = "chiri";
+    tag = "app-v${finalAttrs.version}";
+    hash = "sha256-ASmDHMlp+jNA/8uJ78SLv/2plG41KYkKdel2WpMGwq8=";
+  };
+
+  cargoHash = "sha256-BeEpTFKWr81vNBUhHOnfrJ/yNgpZGDExnaxvIbwkBMs=";
 
-    src = fetchFromGitHub {
-      owner = "chiriapp";
-      repo = "chiri";
-      tag = "app-v${finalAttrs.version}";
-      hash = "sha256-ASmDHMlp+jNA/8uJ78SLv/2plG41KYkKdel2WpMGwq8=";
-    };
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    hash = "sha256-IQgYbkGsPC0TbqcDxhOgVWFmpxprCCwrQI7QJx4IpAc=";
+    fetcherVersion = 4;
+  };
 
-    cargoHash = "sha256-BeEpTFKWr81vNBUhHOnfrJ/yNgpZGDExnaxvIbwkBMs=";
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs_26
+    pkg-config
+    pnpm
+    pnpmConfigHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook4
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
+  ];
 
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src;
-      pnpm = pnpm-patched;
-      hash = "sha256-IQgYbkGsPC0TbqcDxhOgVWFmpxprCCwrQI7QJx4IpAc=";
-      fetcherVersion = 4;
-    };
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    libayatana-appindicator
+    webkitgtk_4_1
+  ];
 
-    nativeBuildInputs = [
-      cargo-tauri.hook
-      nodejs_26
-      pnpmConfigHook
-      pnpm-patched
-      pkg-config
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      wrapGAppsHook4
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      makeBinaryWrapper
-    ];
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
 
-    buildInputs = [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      glib-networking
-      libayatana-appindicator
-      webkitgtk_4_1
-    ];
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      for libappindicatorRs in $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs; do
+        if [[ -f "$libappindicatorRs" ]]; then
+          substituteInPlace "$libappindicatorRs" \
+            --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+        fi
+      done
+    ''
+    + ''
+      substituteInPlace src-tauri/tauri.conf.json \
+        --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
+    '';
 
-    cargoRoot = "src-tauri";
-    buildAndTestSubdir = "src-tauri";
+  # This is needed since the signing keys are private, and are only used in CI during releases anyways. Regular users won't need this.
+  preBuild = ''
+    unset TAURI_SIGNING_PRIVATE_KEY
+    unset TAURI_SIGNING_PUBLIC_KEY
+    pnpm build
+  '';
 
-    postPatch =
-      lib.optionalString stdenv.hostPlatform.isLinux ''
-        for libappindicatorRs in $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs; do
-          if [[ -f "$libappindicatorRs" ]]; then
-            substituteInPlace "$libappindicatorRs" \
-              --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/bin
+        makeWrapper "$out/Applications/Chiri.app/Contents/MacOS/chiri" "$out/bin/chiri"
+      ''
+    else
+      ''
+        mv $out/bin/Chiri $out/bin/chiri
+        for desktopFile in \
+          $out/share/applications/Chiri.desktop \
+          $out/share/applications/garden.chiri.Chiri.desktop
+        do
+          if [ -f "$desktopFile" ]; then
+            substituteInPlace "$desktopFile" \
+              --replace-fail "Exec=Chiri" "Exec=chiri"
           fi
         done
-      ''
-      + ''
-        substituteInPlace src-tauri/tauri.conf.json \
-          --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
       '';
 
-    # This is needed since the signing keys are private, and are only used in CI during releases anyways. Regular users won't need this.
-    preBuild = ''
-      unset TAURI_SIGNING_PRIVATE_KEY
-      unset TAURI_SIGNING_PUBLIC_KEY
-      pnpm build
-    '';
-
-    postInstall =
-      if stdenv.hostPlatform.isDarwin then
-        ''
-          mkdir -p $out/bin
-          makeWrapper "$out/Applications/Chiri.app/Contents/MacOS/chiri" "$out/bin/chiri"
-        ''
-      else
-        ''
-          mv $out/bin/Chiri $out/bin/chiri
-          for desktopFile in \
-            $out/share/applications/Chiri.desktop \
-            $out/share/applications/garden.chiri.Chiri.desktop
-          do
-            if [ -f "$desktopFile" ]; then
-              substituteInPlace "$desktopFile" \
-                --replace-fail "Exec=Chiri" "Exec=chiri"
-            fi
-          done
-        '';
-
-    doCheck = false;
+  doCheck = false;
 
-    passthru.updateScript = nix-update-script;
+  passthru.updateScript = nix-update-script;
 
-    meta = {
-      description = "Cross-platform CalDAV task management app";
-      homepage = "https://github.com/chiriapp/chiri";
-      changelog = "https://github.com/chiriapp/chiri/releases/tag/app-v${finalAttrs.version}";
-      license = lib.licenses.zlib;
-      maintainers = with lib.maintainers; [ SapphoSys ];
-      mainProgram = "chiri";
-      platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    };
-  }
-)
+  meta = {
+    description = "Cross-platform CalDAV task management app";
+    homepage = "https://github.com/chiriapp/chiri";
+    changelog = "https://github.com/chiriapp/chiri/releases/tag/app-v${finalAttrs.version}";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ SapphoSys ];
+    mainProgram = "chiri";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
