From: "onatustun" <git@onatustun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spell-cli: init at 0-unstable-2026-05-17
Date: Sun, 17 May 2026 15:20:36 +0000
Message-ID: <521276.patch.3b6248d675f9@nixpkgs.nixlore.dev>
In-Reply-To: <521276@nixpkgs.nixlore.dev>
References: <521276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521276/commits/3b6248d675f92f692debe88261cad6300e8142bb
X-GitHub-Login: onatustun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spell-cli/package.nix         | 100 ++++++++++++++++++
 pkgs/by-name/sp/spell-cli/skia-externals.json |  67 ++++++++++++
 2 files changed, 167 insertions(+)
 create mode 100644 pkgs/by-name/sp/spell-cli/package.nix
 create mode 100644 pkgs/by-name/sp/spell-cli/skia-externals.json

diff --git a/pkgs/by-name/sp/spell-cli/package.nix b/pkgs/by-name/sp/spell-cli/package.nix
new file mode 100644
index 000000000000..45c68c13c047
--- /dev/null
+++ b/pkgs/by-name/sp/spell-cli/package.nix
@@ -0,0 +1,100 @@
+{
+  rustPlatform,
+  clangStdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  removeReferencesTo,
+  dbus,
+  fontconfig,
+  libxkbcommon,
+  lib,
+  gn,
+  ninja,
+  linkFarm,
+  fetchgit,
+  runCommand,
+}:
+rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
+  pname = "spell-cli";
+  version = "0-unstable-2026-05-17";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vimyoung";
+    repo = "spell";
+    rev = "97d643605eab510a60cce8bf2310afa25c2d41a6";
+    hash = "sha256-W6zvIBqglrU+H+nFRztv6uP4XOqarrl7LhUxkrAvJE0=";
+  };
+
+  cargoHash = "sha256-lXAwef5zc69+R+t2QrxzHORZEB+sglu1fgK+4Ly4MJg=";
+
+  cargoBuildFlags = [
+    "--package"
+    "spell-cli"
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeBuildInputs = [
+    pkg-config
+    python3 # skia
+    removeReferencesTo
+  ];
+
+  buildInputs = [
+    dbus
+    fontconfig
+    libxkbcommon
+    rustPlatform.bindgenHook
+  ];
+
+  env = {
+    SKIA_GN_COMMAND = lib.getExe gn;
+    SKIA_NINJA_COMMAND = lib.getExe ninja;
+
+    SKIA_SOURCE_DIR =
+      let
+        repo = fetchFromGitHub {
+          owner = "rust-skia";
+          repo = "skia";
+          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
+          tag = "m142-0.89.1";
+          hash = "sha256-J7mBQ124/dODxX6MsuMW1NHizCMATAqdSzwxpP2afgk=";
+        };
+
+        # The externals for skia are taken from skia/DEPS
+        externals = linkFarm "skia-externals" (
+          lib.mapAttrsToList (name: value: {
+            inherit name;
+            path = fetchgit value;
+          }) (lib.importJSON ./skia-externals.json)
+        );
+      in
+      runCommand "source" { } ''
+        cp -R ${repo} $out
+        chmod -R +w $out
+        ln -s ${externals} $out/third_party/externals
+      '';
+  };
+
+  postFixup = ''
+    # library skia embeds the path to its sources
+    remove-references-to -t "$SKIA_SOURCE_DIR" \
+      $out/bin/sp
+  '';
+
+  disallowedReferences = [ finalAttrs.env.SKIA_SOURCE_DIR ];
+
+  meta = {
+    description = "Make desktop widgets by the mystic arts of Spell !!";
+    homepage = "https://vimyoung.github.io/Spell/";
+    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    mainProgram = "sp";
+    maintainers = with lib.maintainers; [ onatustun ];
+  };
+})
diff --git a/pkgs/by-name/sp/spell-cli/skia-externals.json b/pkgs/by-name/sp/spell-cli/skia-externals.json
new file mode 100644
index 000000000000..72fd3aba6855
--- /dev/null
+++ b/pkgs/by-name/sp/spell-cli/skia-externals.json
@@ -0,0 +1,67 @@
+{
+  "brotli": {
+    "url": "https://skia.googlesource.com/external/github.com/google/brotli.git",
+    "rev": "6d03dfbedda1615c4cba1211f8d81735575209c8",
+    "hash": "sha256-wnHEQY/NYS48sMPElUWSeLsETyQbWw2sMScc4geaPFA="
+  },
+  "d3d12allocator": {
+    "url": "https://skia.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/D3D12MemoryAllocator.git",
+    "rev": "169895d529dfce00390a20e69c2f516066fe7a3b",
+    "hash": "sha256-5DbR/3Lb0eMBpHNf7MtZOb1C0QrNlx/ZvPVbCxxF9eQ="
+  },
+  "expat": {
+    "url": "https://chromium.googlesource.com/external/github.com/libexpat/libexpat.git",
+    "rev": "8e49998f003d693213b538ef765814c7d21abada",
+    "hash": "sha256-zP2kiB4nyLi0/I8OsRhxKG0qRGPe2ALLQ+HHfqlBJ6Y="
+  },
+  "freetype": {
+    "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
+    "rev": "1518bc83d26b434031bd12c706ac3c7dab3902fd",
+    "hash": "sha256-BUUNYa/GclctK6INxYxxDK11yx2RPVekngi5T0IRZ9k="
+  },
+  "harfbuzz": {
+    "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
+    "rev": "08b52ae2e44931eef163dbad71697f911fadc323",
+    "hash": "sha256-sP9FQLUEgTZFlvfYqSZnzZqBMxVotzD0FKKsu3/OdUw="
+  },
+  "icu": {
+    "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
+    "rev": "364118a1d9da24bb5b770ac3d762ac144d6da5a4",
+    "hash": "sha256-frsmwYMiFixEULsE91x5+p98DvkyC0s0fNupqjoRnvg="
+  },
+  "libjpeg-turbo": {
+    "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git",
+    "rev": "e14cbfaa85529d47f9f55b0f104a579c1061f9ad",
+    "hash": "sha256-Ig+tmprZDvlf/M72/DTar2pbxat9ZElgSqdXdoM0lPs="
+  },
+  "libpng": {
+    "url": "https://skia.googlesource.com/third_party/libpng.git",
+    "rev": "ed217e3e601d8e462f7fd1e04bed43ac42212429",
+    "hash": "sha256-Mo1M8TuVaoSIb7Hy2u6zgjZ1DKgpmgNmGRP6dGg/aTs="
+  },
+  "libwebp": {
+    "url": "https://chromium.googlesource.com/webm/libwebp.git",
+    "rev": "845d5476a866141ba35ac133f856fa62f0b7445f",
+    "hash": "sha256-lH5wpzaCCPCfW2rHevJ7MQ6WpTYkh2LljLvD1nq36To="
+  },
+  "vulkanmemoryallocator": {
+    "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator",
+    "rev": "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191",
+    "hash": "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I="
+  },
+  "spirv-cross": {
+    "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
+    "rev": "b8fcf307f1f347089e3c46eb4451d27f32ebc8d3",
+    "hash": "sha256-H43M9DXfEuyKuvo6rjb5k0KEbYOSFodbPJh8ZKY4PQg="
+  },
+  "wuffs": {
+    "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
+    "rev": "e3f919ccfe3ef542cfc983a82146070258fb57f8",
+    "hash": "sha256-373d2F/STcgCHEq+PO+SCHrKVOo6uO1rqqwRN5eeBCw="
+  },
+  "zlib": {
+    "url": "https://chromium.googlesource.com/chromium/src/third_party/zlib",
+    "rev": "646b7f569718921d7d4b5b8e22572ff6c76f2596",
+    "hash": "sha256-jNj6SuTZ5/a7crtYhxW3Q/TlfRMNMfYIVxDlr7bYdzQ="
+  }
+}
