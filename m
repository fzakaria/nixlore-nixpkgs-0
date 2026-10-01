From: "rebiz" <1296550727652610189+rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pake: init at 3.17.2
Date: Thu, 01 Oct 2026 05:51:10 +0000
Message-ID: <568899.patch.95c3374e1cf5@nixpkgs.nixlore.dev>
In-Reply-To: <568899@nixpkgs.nixlore.dev>
References: <568899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568899/commits/95c3374e1cf52b3a2eddb92f6416c1cfbbe31532
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   5 +
 .../pa/pake/fix-linux-runtime-env.patch       |  58 +++++
 .../fix-nix-build-workspace-and-cache.patch   |  67 ++++++
 pkgs/by-name/pa/pake/package.nix              | 218 ++++++++++++++++++
 4 files changed, 348 insertions(+)
 create mode 100644 pkgs/by-name/pa/pake/fix-linux-runtime-env.patch
 create mode 100644 pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch
 create mode 100644 pkgs/by-name/pa/pake/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3602e064f4b3..a89d392a88c7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24417,6 +24417,11 @@
     githubId = 1973389;
     name = "Reuben D'Netto";
   };
+  rebizzz = {
+    name = "ReBiz";
+    github = "rebizzz";
+    githubId = 70316178;
+  };
   rebmit = {
     name = "Lu Wang";
     email = "rebmit@rebmit.moe";
diff --git a/pkgs/by-name/pa/pake/fix-linux-runtime-env.patch b/pkgs/by-name/pa/pake/fix-linux-runtime-env.patch
new file mode 100644
index 000000000000..04ed97b345b4
--- /dev/null
+++ b/pkgs/by-name/pa/pake/fix-linux-runtime-env.patch
@@ -0,0 +1,58 @@
+diff -ruN a/src-tauri/pake.json b/src-tauri/pake.json
+--- a/src-tauri/pake.json	2026-10-01 15:27:19.935193448 +0530
++++ b/src-tauri/pake.json	2026-10-01 15:27:19.952193481 +0530
+@@ -27,7 +27,7 @@
+   ],
+   "user_agent": {
+     "macos": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Safari/605.1.15",
+-    "linux": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36",
++    "linux": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.3 Safari/605.1.15",
+     "windows": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36"
+   },
+   "system_tray": {
+diff -ruN a/src-tauri/src/main.rs b/src-tauri/src/main.rs
+--- a/src-tauri/src/main.rs	2026-10-01 15:27:19.944193466 +0530
++++ b/src-tauri/src/main.rs	2026-10-01 15:27:19.956193488 +0530
+@@ -4,5 +4,42 @@
+ )]
+ 
+ fn main() {
++    #[cfg(target_os = "linux")]
++    {
++        let gio_modules = "@GIO_EXTRA_MODULES@";
++        match std::env::var("GIO_EXTRA_MODULES") {
++            Ok(val) => {
++                if !val.split(':').any(|p| p == gio_modules) {
++                    std::env::set_var("GIO_EXTRA_MODULES", format!("{}:{}", gio_modules, val));
++                }
++            }
++            Err(_) => {
++                std::env::set_var("GIO_EXTRA_MODULES", gio_modules);
++            }
++        }
++        let gst_plugins = "@GST_PLUGIN_SYSTEM_PATH_1_0@";
++        match std::env::var("GST_PLUGIN_SYSTEM_PATH_1_0") {
++            Ok(val) => {
++                if !val.split(':').any(|p| p == gst_plugins) {
++                    std::env::set_var("GST_PLUGIN_SYSTEM_PATH_1_0", format!("{}:{}", gst_plugins, val));
++                }
++            }
++            Err(_) => {
++                std::env::set_var("GST_PLUGIN_SYSTEM_PATH_1_0", gst_plugins);
++            }
++        }
++        if std::env::var_os("WEBKIT_GST_ALLOWED_URI_PROTOCOLS").is_none() {
++            std::env::set_var("WEBKIT_GST_ALLOWED_URI_PROTOCOLS", "asset");
++        }
++        if std::env::var_os("__NV_DISABLE_EXPLICIT_SYNC").is_none() {
++            std::env::set_var("__NV_DISABLE_EXPLICIT_SYNC", "1");
++        }
++        if std::env::var_os("GST_PLUGIN_FEATURE_RANK").is_none() {
++            std::env::set_var("GST_PLUGIN_FEATURE_RANK", "vaav1dec:NONE,vavp9dec:NONE,vah264dec:NONE,vah265dec:NONE,vavp8dec:NONE");
++        }
++        if std::env::var("GDK_BACKEND").as_deref() == Ok("wayland,x11") && std::env::var_os("DISPLAY").is_some() {
++            std::env::set_var("GDK_BACKEND", "x11");
++        }
++    }
+     app_lib::run()
+ }
diff --git a/pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch b/pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch
new file mode 100644
index 000000000000..2598a2694978
--- /dev/null
+++ b/pkgs/by-name/pa/pake/fix-nix-build-workspace-and-cache.patch
@@ -0,0 +1,67 @@
+diff -uprN a/bin/utils/build-workspace.ts b/bin/utils/build-workspace.ts
+--- a/bin/utils/build-workspace.ts	1970-01-01 05:30:01.000000000 +0530
++++ b/bin/utils/build-workspace.ts	2026-10-01 12:56:41.789623290 +0530
+@@ -41,6 +41,19 @@ export function throwIfBuildCancelled():
+   getBuildCancellationSignal()?.throwIfAborted();
+ }
+ 
++async function makeWritable(dir: string): Promise<void> {
++  const entries = await fs.readdir(dir, { withFileTypes: true });
++  for (const entry of entries) {
++    const fullPath = path.join(dir, entry.name);
++    if (entry.isSymbolicLink()) continue;
++    const stat = await fs.stat(fullPath);
++    await fs.chmod(fullPath, stat.mode | 0o200);
++    if (entry.isDirectory()) {
++      await makeWritable(fullPath);
++    }
++  }
++}
++
+ /** Copy only build inputs; cached or previously generated user content is not a template. */
+ export async function createBuildWorkspace(sourceDirectory: string) {
+   const directory = await fs.mkdtemp(path.join(os.tmpdir(), 'pake-build-'));
+@@ -77,6 +90,7 @@ export async function createBuildWorkspa
+         process.platform === 'win32' ? 'junction' : 'dir',
+       );
+     }
++    await makeWritable(directory);
+     return directory;
+   } catch (error) {
+     await fs.remove(directory);
+@@ -155,10 +169,19 @@ export async function acquireBuildCache(
+ 
+ export async function enterBuildWorkspace() {
+   const previousTarget = process.env.CARGO_TARGET_DIR;
+-  const targetDirectory = path.resolve(
+-    packageDirectory,
+-    previousTarget || 'src-tauri/target',
+-  );
++  let defaultTarget = path.resolve(packageDirectory, 'src-tauri/target');
++  try {
++    await fs.access(packageDirectory, fs.constants.W_OK);
++  } catch {
++    defaultTarget = path.join(
++      process.env.XDG_CACHE_HOME || path.join(os.homedir(), '.cache'),
++      'pake',
++      'target',
++    );
++  }
++  const targetDirectory = previousTarget
++    ? path.resolve(previousTarget)
++    : defaultTarget;
+   const directory = await createBuildWorkspace(packageDirectory);
+   let release: (() => Promise<void>) | undefined;
+   setBuildDirectory(directory);
+diff -uprN a/bin/utils/platform.ts b/bin/utils/platform.ts
+--- a/bin/utils/platform.ts	1970-01-01 05:30:01.000000000 +0530
++++ b/bin/utils/platform.ts	2026-10-01 12:56:52.018617423 +0530
+@@ -97,5 +97,8 @@ export function detectLinuxPackageFamily
+ // instead of a .deb their package manager cannot install. AppImage stays as a
+ // universal fallback in both cases.
+ export function getDefaultLinuxTargets(): string {
++  if (process.env.PAKE_DEFAULT_TARGETS) {
++    return process.env.PAKE_DEFAULT_TARGETS;
++  }
+   return detectLinuxPackageFamily() === 'rpm' ? 'rpm,appimage' : 'deb,appimage';
+ }
diff --git a/pkgs/by-name/pa/pake/package.nix b/pkgs/by-name/pa/pake/package.nix
new file mode 100644
index 000000000000..2b0f0e1a0c1f
--- /dev/null
+++ b/pkgs/by-name/pa/pake/package.nix
@@ -0,0 +1,218 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+
+  withRust ? true,
+  cargo,
+  rustc,
+  pkg-config,
+
+  at-spi2-core,
+  ayatana-ido,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gst_all_1,
+  gtk3,
+  harfbuzz,
+  libayatana-appindicator,
+  libayatana-indicator,
+  libdbusmenu-gtk3,
+  libsoup_3,
+  openssl,
+  pango,
+  pipewire,
+  webkitgtk_4_1,
+  zlib,
+
+  withDeb ? true,
+  withAppImage ? false,
+  withArch ? true,
+  binutils,
+  libarchive,
+  withRpm ? false,
+  rpm,
+
+  extraPkgs ? pkgs: [ ],
+  extraLibraries ? pkgs: [ ],
+}:
+
+let
+  pnpm = pnpm_10;
+
+  defaultTargets = lib.concatStringsSep "," (
+    lib.optional withDeb "deb"
+    ++ lib.optional withAppImage "appimage"
+    ++ lib.optional withArch "zst"
+    ++ lib.optional withRpm "rpm"
+  );
+
+  gstPlugins = [
+    gst_all_1.gstreamer.out
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-rs
+    pipewire
+  ];
+
+  gstPluginPath = lib.makeSearchPath "lib/gstreamer-1.0" gstPlugins;
+
+  libraries = [
+    at-spi2-core
+    ayatana-ido
+    cairo
+    gdk-pixbuf
+    glib
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gtk3
+    harfbuzz
+    libayatana-appindicator
+    libayatana-indicator
+    libdbusmenu-gtk3
+    libsoup_3
+    openssl
+    pango
+    pipewire
+    webkitgtk_4_1
+    zlib
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pake";
+  version = "3.17.2";
+
+  src = fetchFromGitHub {
+    owner = "tw93";
+    repo = "Pake";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-UbsbrkNHczzwg6B9NkhRi9cofa7IqHnq7zg4bYPqAz4=";
+  };
+
+  patches = [
+    ./fix-nix-build-workspace-and-cache.patch
+    ./fix-linux-runtime-env.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src-tauri/src/main.rs \
+      --subst-var-by GIO_EXTRA_MODULES "${glib-networking}/lib/gio/modules" \
+      --subst-var-by GST_PLUGIN_SYSTEM_PATH_1_0 "${gstPluginPath}"
+  '';
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-GrX0TXUDzcmyIlQexq90eJiQ+C62kGdC815dJ0AibN4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+    makeWrapper
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run cli:build
+    CI=true pnpm prune --prod
+    find node_modules -xtype l -delete
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pake $out/bin
+    cp -r dist node_modules package.json src-tauri $out/lib/pake/
+
+    makeWrapper ${nodejs}/bin/node $out/bin/pake \
+      --add-flags "$out/lib/pake/dist/cli.js" \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            nodejs
+            pnpm
+          ]
+          ++ lib.optionals withRust [
+            cargo
+            rustc
+            stdenv.cc
+            pkg-config
+          ]
+          ++ lib.optionals withArch [
+            binutils
+            libarchive
+          ]
+          ++ lib.optionals withRpm [
+            rpm
+          ]
+          ++ (extraPkgs finalAttrs.finalPackage)
+        )
+      } \
+      --prefix PKG_CONFIG_PATH : "${
+        lib.makeSearchPathOutput "dev" "lib/pkgconfig" (
+          libraries ++ (extraLibraries finalAttrs.finalPackage)
+        )
+      }:${
+        lib.makeSearchPathOutput "dev" "share/pkgconfig" (
+          libraries ++ (extraLibraries finalAttrs.finalPackage)
+        )
+      }" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (libraries ++ (extraLibraries finalAttrs.finalPackage))
+      }" \
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${gstPluginPath}" \
+      --prefix WEBKIT_GST_ALLOWED_URI_PROTOCOLS : "asset" \
+      --set-default GST_PLUGIN_FEATURE_RANK "vaav1dec:NONE,vavp9dec:NONE,vah264dec:NONE,vah265dec:NONE,vavp8dec:NONE" \
+      --set-default __NV_DISABLE_EXPLICIT_SYNC "1" \
+      --set-default RUSTFLAGS "-C link-arg=-Wl,-rpath,${
+        lib.makeLibraryPath (libraries ++ (extraLibraries finalAttrs.finalPackage))
+      }" \
+      --set-default TAURI_LINUX_AYATANA_APPINDICATOR "1" \
+      ${lib.optionalString (
+        defaultTargets != ""
+      ) ''--set-default PAKE_DEFAULT_TARGETS "${defaultTargets}"''}
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Turn any webpage into a desktop app with Rust and Tauri";
+    homepage = "https://github.com/tw93/Pake";
+    changelog = "https://github.com/tw93/Pake/releases/tag/V${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ rebizzz ];
+    mainProgram = "pake";
+    platforms = lib.platforms.unix;
+  };
+})
