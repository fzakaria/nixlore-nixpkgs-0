From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ags_1: drop
Date: Fri, 18 Sep 2026 15:46:30 +0000
Message-ID: <564635.patch.4a60e2439501@nixpkgs.nixlore.dev>
In-Reply-To: <564635@nixpkgs.nixlore.dev>
References: <564635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564635/commits/4a60e2439501896d949fa776654897c0f7dc4045
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags_1/package.nix | 90 -------------------------------
 pkgs/by-name/ag/ags_1/ts59.patch  | 19 -------
 pkgs/by-name/ag/ags_1/ts7.patch   | 27 ----------
 pkgs/top-level/aliases.nix        |  1 +
 4 files changed, 1 insertion(+), 136 deletions(-)
 delete mode 100644 pkgs/by-name/ag/ags_1/package.nix
 delete mode 100644 pkgs/by-name/ag/ags_1/ts59.patch
 delete mode 100644 pkgs/by-name/ag/ags_1/ts7.patch

diff --git a/pkgs/by-name/ag/ags_1/package.nix b/pkgs/by-name/ag/ags_1/package.nix
deleted file mode 100644
index 0255979c6b5d..000000000000
--- a/pkgs/by-name/ag/ags_1/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  gobject-introspection,
-  gjs,
-  glib-networking,
-  gnome-bluetooth,
-  gtk-layer-shell,
-  libpulseaudio,
-  libsoup_3,
-  networkmanager,
-  upower,
-  typescript_7,
-  wrapGAppsHook3,
-  linux-pam,
-  nix-update-script,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "ags";
-  version = "1.8.2";
-
-  src = fetchFromGitHub {
-    owner = "Aylur";
-    repo = "ags";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ebnkUaee/pnfmw1KmOZj+MP1g5wA+8BT/TPKmn4Dkwc=";
-    fetchSubmodules = true;
-  };
-
-  npmDepsHash = "sha256-ucWdADdMqAdLXQYKGOXHNRNM9bhjKX4vkMcQ8q/GZ20=";
-
-  mesonFlags = [ (lib.mesonBool "build_types" true) ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gjs
-    gobject-introspection
-    typescript_7
-    wrapGAppsHook3
-  ];
-
-  # Most of the build inputs here are basically needed for their typelibs.
-  buildInputs = [
-    gjs
-    glib-networking
-    gnome-bluetooth
-    gtk-layer-shell
-    libpulseaudio
-    libsoup_3
-    linux-pam
-    networkmanager
-    upower
-  ];
-
-  patches = [
-    # Workaround for TypeScript 5.9: https://github.com/Aylur/ags/issues/725#issuecomment-3070009695
-    ./ts59.patch
-    # Workaround for TypeScript 7
-    ./ts7.patch
-  ];
-
-  postPatch = ''
-    chmod u+x ./post_install.sh && patchShebangs ./post_install.sh
-
-    # JS ERROR: TypeError: Repository.prepend_search_path is not a function
-    substituteInPlace src/com.github.Aylur.ags.js.in \
-      --replace-fail "Repository.prepend" "Repository.dup_default().prepend"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/Aylur/ags";
-    description = "EWW-inspired widget system as a GJS library";
-    changelog = "https://github.com/Aylur/ags/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      johnrtitor
-    ];
-    mainProgram = "ags";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ag/ags_1/ts59.patch b/pkgs/by-name/ag/ags_1/ts59.patch
deleted file mode 100644
index 5f3f9bb29f33..000000000000
--- a/pkgs/by-name/ag/ags_1/ts59.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/src/service/greetd.ts b/src/service/greetd.ts
-index 10a475e..621a427 100644
---- a/src/service/greetd.ts
-+++ b/src/service/greetd.ts
-@@ -101,8 +101,12 @@ export class Greetd extends Service {
-             ostream.put_int32(json.length, null);
-             ostream.put_string(json, null);
- 
--            const data = await istream.read_bytes_async(4, GLib.PRIORITY_DEFAULT, null);
--            const length = new Uint32Array(data.get_data()?.buffer || [0])[0];
-+            const data = (
-+                await istream.read_bytes_async(4, GLib.PRIORITY_DEFAULT, null)
-+            ).get_data();
-+            const length = data
-+                ? new DataView(data.buffer, data.byteOffset, data.byteLength).getUint32(0, true)
-+                : 0;
-             const res = await istream.read_bytes_async(length, GLib.PRIORITY_DEFAULT, null);
-             return JSON.parse(this._decoder.decode(res.get_data()!)) as Response;
-         } finally {
diff --git a/pkgs/by-name/ag/ags_1/ts7.patch b/pkgs/by-name/ag/ags_1/ts7.patch
deleted file mode 100644
index 37950d41e439..000000000000
--- a/pkgs/by-name/ag/ags_1/ts7.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/tsconfig.json b/tsconfig.json
-index 7f3406d..f03a43a 100644
---- a/tsconfig.json
-+++ b/tsconfig.json
-@@ -9,11 +9,20 @@
-         "checkJs": false,
-         "outDir": "_build/tsc-out",
-         "strict": true,
--        "moduleResolution": "node",
--        "baseUrl": ".",
-+        "rootDir": "./src",
-         "typeRoots": [
-             "./node_modules/@girs"
-         ],
-+        "types": [
-+            "cairo-1.0",
-+            "dbusmenugtk3-0.4",
-+            "gjs",
-+            "gtk-3.0",
-+            "gvc-1.0",
-+            "nm-1.0",
-+            "notify-0.7",
-+            "soup-3.0"
-+        ],
-         "skipLibCheck": true,
-         "forceConsistentCasingInFileNames": true
-     },
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c2cdc39e74cd..75a7c3988dde 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -288,6 +288,7 @@ mapAliases {
   afterstep = throw "'afterstep' has been removed as it was unmaintained upstream and depends on the deprecated GTK2 engine."; # Added 2026-07-23
   afuse = throw "'afuse' has been removed as it is unmaintained upstream, and depends on fuse2, which is deprecated"; # Added 2026-05-05
   agrep = throw "'agrep' has been removed due to lack of upstream maintenance. Consider using 'tre' or 'ugrep' instead."; # Added 2025-12-28
+  ags_1 = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
   ahoviewer = throw "'ahoviewer' has been removed as it was unmaintained upstream and the packaged version depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
   akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
