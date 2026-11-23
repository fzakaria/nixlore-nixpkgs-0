From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alcom{,-unwrapped}: add patch to launch Unity under unityhub's fhsEnv
Date: Mon, 23 Nov 2026 22:56:40 +0000
Message-ID: <592312.patch.7e8f19ca8d1f@nixpkgs.nixlore.dev>
In-Reply-To: <592312@nixpkgs.nixlore.dev>
References: <592312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592312/commits/7e8f19ca8d1fc4b84538db0bfee239e597a92ac2
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits the package into alcom-unwrapped and alcom, the -unwrapped
package applies the patch but doesn't set the environment variable to
avoid costly rebuilds if the unityhub fhsEnv changes.

The wrapped package simply sets the NIXPKGS_UNITYHUB_FHSENV environment
variable.
---
 pkgs/by-name/al/alcom-unwrapped/package.nix   |  99 ++++++++++++++++
 .../al/alcom-unwrapped/unity-fhsenv.patch     |  37 ++++++
 pkgs/by-name/al/alcom/package.nix             | 111 ++++--------------
 3 files changed, 162 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/al/alcom-unwrapped/package.nix
 create mode 100644 pkgs/by-name/al/alcom-unwrapped/unity-fhsenv.patch

diff --git a/pkgs/by-name/al/alcom-unwrapped/package.nix b/pkgs/by-name/al/alcom-unwrapped/package.nix
new file mode 100644
index 000000000000..87ab4e02ebe7
--- /dev/null
+++ b/pkgs/by-name/al/alcom-unwrapped/package.nix
@@ -0,0 +1,99 @@
+{
+  aws-lc,
+  cargo-about,
+  cargo-tauri,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  glib-networking,
+  lib,
+  libsoup_3,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+}:
+let
+  subdir = "vrc-get-gui";
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "alcom";
+  version = "1.1.10";
+  src = fetchFromGitHub {
+    owner = "vrc-get";
+    repo = "vrc-get";
+    tag = "gui-v${finalAttrs.version}";
+    hash = "sha256-qC9kCIIdXq9KmwBQyxSBg7jJ+37Oy4x9n7nGkd2zKNQ=";
+  };
+  patches = [
+    ./unity-fhsenv.patch
+  ];
+
+  nativeBuildInputs = [
+    cargo-about
+    cargo-tauri.hook
+    makeBinaryWrapper
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    aws-lc
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    libsoup_3
+    webkitgtk_4_1
+  ];
+
+  cargoHash = "sha256-i8pdbdnovEUILiD2bG15UjlOngSxlMEMCx6W6J1ExP0=";
+  buildFeatures = [ "no-self-updater" ];
+  buildAndTestSubdir = subdir;
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 ${subdir}/icons/icon.png $out/share/icons/hicolor/512x512/apps/ALCOM.png
+      for size in 32x32 64x64 128x128 128x128@2x; do
+        install -Dm644 ${subdir}/icons/$size.png $out/share/icons/hicolor/''${size%x}/apps/ALCOM.png
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeWrapper $out/Applications/ALCOM.app/Contents/MacOS/ALCOM $out/bin/ALCOM
+    '';
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/${subdir}";
+    hash = "sha256-flWM2ctaGak/KaTZ5sCj3Z28vIqOeiX8VJMTaIxg2fw=";
+  };
+  npmRoot = subdir;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^gui-v([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Experimental GUI application to manage VRChat Unity Projects";
+    homepage = "https://github.com/vrc-get/vrc-get";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      ImSapphire
+    ];
+    mainProgram = "ALCOM";
+  };
+})
diff --git a/pkgs/by-name/al/alcom-unwrapped/unity-fhsenv.patch b/pkgs/by-name/al/alcom-unwrapped/unity-fhsenv.patch
new file mode 100644
index 000000000000..74b3615a597d
--- /dev/null
+++ b/pkgs/by-name/al/alcom-unwrapped/unity-fhsenv.patch
@@ -0,0 +1,37 @@
+diff --git a/vrc-get-gui/src/commands/project.rs b/vrc-get-gui/src/commands/project.rs
+index 960ef980..761dbb3f 100644
+--- a/vrc-get-gui/src/commands/project.rs
++++ b/vrc-get-gui/src/commands/project.rs
+@@ -505,7 +505,22 @@ pub async fn project_open_unity(
+ 
+     let unity_args = custom_args.or_else(|| config.get().default_unity_arguments.clone());
+     tokio::spawn(async move {
+-        let mut args = vec!["-projectPath".as_ref(), OsStr::new(project_path.as_str())];
++        let (executable, mut args) =
++            if let Ok(fhsenv_path) = std::env::var("NIXPKGS_UNITYHUB_FHSENV") {
++                (
++                    fhsenv_path,
++                    vec![
++                        unity_path.as_ref(),
++                        "-projectPath".as_ref(),
++                        OsStr::new(project_path.as_str()),
++                    ],
++                )
++            } else {
++                (
++                    unity_path,
++                    vec!["-projectPath".as_ref(), OsStr::new(project_path.as_str())],
++                )
++            };
+ 
+         if let Some(unity_args) = &unity_args {
+             args.extend(unity_args.iter().map(OsStr::new));
+@@ -513,7 +528,7 @@ pub async fn project_open_unity(
+             args.extend(DEFAULT_UNITY_ARGUMENTS.iter().map(OsStr::new));
+         }
+ 
+-        if let Err(e) = crate::os::start_command("Unity".as_ref(), unity_path.as_ref(), &args).await
++        if let Err(e) = crate::os::start_command("Unity".as_ref(), executable.as_ref(), &args).await
+         {
+             log::error!("Launching Unity: {e}");
+         }
diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index c1feb7901685..0ecf20ed99af 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -1,96 +1,37 @@
 {
-  aws-lc,
-  cargo-about,
-  cargo-tauri,
-  fetchFromGitHub,
-  fetchNpmDeps,
-  glib-networking,
+  alcom-unwrapped,
   lib,
-  libsoup_3,
   makeBinaryWrapper,
-  nix-update-script,
-  nodejs,
-  npmHooks,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-  webkitgtk_4_1,
-  wrapGAppsHook4,
+  runCommand,
+  unityhub,
 }:
 let
-  subdir = "vrc-get-gui";
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "alcom";
-  version = "1.1.10";
-  src = fetchFromGitHub {
-    owner = "vrc-get";
-    repo = "vrc-get";
-    tag = "gui-v${finalAttrs.version}";
-    hash = "sha256-qC9kCIIdXq9KmwBQyxSBg7jJ+37Oy4x9n7nGkd2zKNQ=";
+  fhsEnv = unityhub.fhsEnv.override {
+    dieWithParent = false;
   };
+in
+runCommand "alcom-${alcom-unwrapped.version}"
+  {
+    pname = "alcom";
+    inherit (alcom-unwrapped) version;
 
-  nativeBuildInputs = [
-    cargo-about
-    cargo-tauri.hook
-    makeBinaryWrapper
-    nodejs
-    npmHooks.npmConfigHook
-    pkg-config
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    aws-lc
-    openssl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    glib-networking
-    libsoup_3
-    webkitgtk_4_1
-  ];
+    __structuredAttrs = true;
+    strictDeps = true;
 
-  cargoHash = "sha256-i8pdbdnovEUILiD2bG15UjlOngSxlMEMCx6W6J1ExP0=";
-  buildFeatures = [ "no-self-updater" ];
-  buildAndTestSubdir = subdir;
+    nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 ${subdir}/icons/icon.png $out/share/icons/hicolor/512x512/apps/ALCOM.png
-      for size in 32x32 64x64 128x128 128x128@2x; do
-        install -Dm644 ${subdir}/icons/$size.png $out/share/icons/hicolor/''${size%x}/apps/ALCOM.png
-      done
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      makeWrapper $out/Applications/ALCOM.app/Contents/MacOS/ALCOM $out/bin/ALCOM
-    '';
+    meta = alcom-unwrapped.meta // {
+      priority = (alcom-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+      longDescription = ''
+        Experimental GUI application to manage VRChat Unity Projects
 
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    inherit (finalAttrs) src;
-    sourceRoot = "${finalAttrs.src.name}/${subdir}";
-    hash = "sha256-flWM2ctaGak/KaTZ5sCj3Z28vIqOeiX8VJMTaIxg2fw=";
-  };
-  npmRoot = subdir;
+        This wrapped package makes ALCOM launch Unity under unityhub's fhsEnv.
+      '';
+    };
+  }
+  ''
+    mkdir -p "$out/bin"
+    makeWrapper ${alcom-unwrapped}/bin/ALCOM "$out/bin/ALCOM" --set NIXPKGS_UNITYHUB_FHSENV ${lib.getExe fhsEnv}
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^gui-v([0-9.]+)$"
-    ];
-  };
-
-  meta = {
-    description = "Experimental GUI application to manage VRChat Unity Projects";
-    homepage = "https://github.com/vrc-get/vrc-get";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      Scrumplex
-      ImSapphire
-    ];
-    mainProgram = "ALCOM";
-  };
-})
+    ln -s ${alcom-unwrapped}/share "$out/share"
+  ''
