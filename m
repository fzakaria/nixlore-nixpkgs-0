From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] libglycin: Add setup hook for patching Rust vendor directory
Date: Sun, 18 Jan 2026 17:57:13 +0000
Message-ID: <481377.patch.c68c6af86cd1@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/c68c6af86cd171134c4014f0f5554890c585c6f3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glycin rust library searches `bwrap` on path. This would require every reverse dependency to add `bubblewrap` to its `PATH`, which would be quite annoying to ensure. Especially when libraries start using glycin.

We provide `passthru.glycinPathsPatch` to perform source-level hardcoding but that doesn't work with apps that use `rustPlatform.cargoSetupHook` since it assumes a setup where snapshots of GNOME sources already contain vendored Rust dependencies under `vendor/`.

The setup hook instead provides a much more flexible approach that uses the `$cargoDepsCopy` variable provided by `cargoSetupHook`, which points to the local, modifiable copy of Cargo dependencies, to patch `src/sandbox.rs` just like `glycinPathsPatch`. If `$cargoDepsCopy` is not found, then the old behavior is used where Cargo dependencies are assumed to be under `vendor/`.

Additionally, the patch requires modifying `Cargo.lock` when using `rustPlatform.fetchCargoVendor`. The setup hook fixes that as well.

Rust programs just need to add `libglycin.patchVendorHook` and it should take care of this.

Co-authored-by: Seth Flynn <getchoo@tuta.io>
Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 doc/hooks/index.md                            |  1 +
 doc/hooks/libglycin.section.md                | 44 +++++++++++++++++++
 doc/redirects.json                            | 15 +++++++
 pkgs/by-name/li/libglycin/package.nix         | 16 +++++++
 .../by-name/li/libglycin/patch-vendor-hook.sh | 38 ++++++++++++++++
 5 files changed, 114 insertions(+)
 create mode 100644 doc/hooks/libglycin.section.md
 create mode 100644 pkgs/by-name/li/libglycin/patch-vendor-hook.sh

diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index cd769cec0373..e7b5972c84d7 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -22,6 +22,7 @@ haredo.section.md
 installShellFiles.section.md
 julec.section.md
 just.section.md
+libglycin.section.md
 libiconv.section.md
 libxml2.section.md
 meson.section.md
diff --git a/doc/hooks/libglycin.section.md b/doc/hooks/libglycin.section.md
new file mode 100644
index 000000000000..a758c1f08d7f
--- /dev/null
+++ b/doc/hooks/libglycin.section.md
@@ -0,0 +1,44 @@
+# libglycin {#libglycin-hooks}
+
+[Glycin](https://gitlab.gnome.org/GNOME/glycin) is a library for sandboxed and extendable image loading.
+
+For most applications using it, individual image formats are loaded through binaries provided by `glycin-loaders`. The paths of these loaders must be injected into the environment, e.g. using [`wrapGAppsHook`](#ssec-gnome-hooks).
+
+[]{#libglycin-patch-vendor-hook} Additionally, for Rust projects `glycin` Rust crate itself requires a patch to become self-contained. `libglycin.patchVendorHook` will do that. This is not needed for projects using the ELF library from `libglycin` package.
+
+## Example code snippet {#libglycin-hooks-example-code-snippet}
+
+```nix
+{
+  lib,
+  rustPlatform,
+  libglycin,
+  glycin-loaders,
+  wrapGAppsHook4,
+}:
+
+rustPlatform.buildRustPackage {
+  # ...
+
+  cargoHash = "...";
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    libglycin.patchVendorHook
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+    )
+  '';
+
+  # ...
+}
+```
+
+## Variables controlling glycin-loaders {#libglycin-hook-variables-controlling}
+
+### `glycinCargoDepsPath` {#glycin-cargo-deps-path}
+
+Path to a directory containing the `glycin` crate to patch. Defaults to the crate directory created by `cargoSetupHook`, or `./vendor/`.
diff --git a/doc/redirects.json b/doc/redirects.json
index cbff4ea2f226..31896397c31f 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2468,6 +2468,21 @@
   "setup-hook-gdk-pixbuf": [
     "index.html#setup-hook-gdk-pixbuf"
   ],
+  "libglycin-hooks": [
+    "index.html#libglycin-hooks"
+  ],
+  "libglycin-patch-vendor-hook": [
+    "index.html#libglycin-patch-vendor-hook"
+  ],
+  "libglycin-hooks-example-code-snippet": [
+    "index.html#libglycin-hooks-example-code-snippet"
+  ],
+  "libglycin-hook-variables-controlling": [
+    "index.html#libglycin-hook-variables-controlling"
+  ],
+  "glycin-cargo-deps-path": [
+    "index.html#glycin-cargo-deps-path"
+  ],
   "ghc": [
     "index.html#ghc"
   ],
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 85036a505e75..137e8aa9eaff 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  makeSetupHook,
   meson,
   ninja,
   pkg-config,
@@ -18,6 +19,8 @@
   gnome,
   replaceVars,
   bubblewrap,
+  jq,
+  moreutils,
   common-updater-scripts,
   _experimental-update-script-combinators,
   buildPackages,
@@ -127,6 +130,19 @@ stdenv.mkDerivation (finalAttrs: {
     glycin3PathsPatch = replaceVars ./fix-glycin-3-paths.patch {
       bwrap = "${bubblewrap}/bin/bwrap";
     };
+
+    patchVendorHook =
+      makeSetupHook
+        {
+          name = "glycinPatchVendorHook";
+        }
+        (
+          replaceVars ./patch-vendor-hook.sh {
+            bwrap = "${bubblewrap}/bin/bwrap";
+            jq = "${jq}/bin/jq";
+            sponge = "${moreutils}/bin/sponge";
+          }
+        );
   };
 
   meta = {
diff --git a/pkgs/by-name/li/libglycin/patch-vendor-hook.sh b/pkgs/by-name/li/libglycin/patch-vendor-hook.sh
new file mode 100644
index 000000000000..1ba389614f2e
--- /dev/null
+++ b/pkgs/by-name/li/libglycin/patch-vendor-hook.sh
@@ -0,0 +1,38 @@
+libglycinPatchVendorHook() {
+  echo "executing libglycinPatchVendorHook"
+
+  local glycinPath
+
+  if [[ -z ${glycinCargoDepsPath:-} ]]; then
+    # When cargoSetupHook is used, `cargoDepsCopy` would be set and preferred.
+    # Otherwise, fallback to vendor/
+    local cargoDepsPath=${cargoDepsCopy:-vendor}
+  fi
+
+  while read -r path; do
+    # Ensure the paths we're patching exist (and that this crate probably isn't something like glycin-utils)
+    if [[ -f $path/src/sandbox.rs ]]; then
+      glycinPath="$path"
+      break
+    fi
+  done < <(find "$cargoDepsPath" -type d -name 'glycin*')
+
+  if [[ -z ${glycinPath:-} ]]; then
+    echo >&2 "error: glycin was not found within the cargo dependencies at '$cargoDepsPath'."
+    echo >&2 "are you sure libglycin.patchVendorHook is still required?"
+    exit 1
+  fi
+  echo "patching glycin crate at '$glycinPath'"
+
+  substituteInPlace "$glycinPath/src/sandbox.rs" \
+    --replace-fail '"bwrap"' '"@bwrap@"'
+
+  # Replace hash of file we patch in vendored glycin.
+  @jq@ \
+    --arg hash "$(sha256sum "$glycinPath/src/sandbox.rs" | cut -d' ' -f 1)" \
+    '.files."src/sandbox.rs" = $hash' \
+    "$glycinPath/.cargo-checksum.json" |
+    @sponge@ "$glycinPath/.cargo-checksum.json"
+}
+
+prePatchHooks+=(libglycinPatchVendorHook)
