From: "Sergio Ribera" <56278796+SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplemoji: init at 1.2.4
Date: Sat, 16 Aug 2025 20:20:13 +0000
Message-ID: <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
In-Reply-To: <434311@nixpkgs.nixlore.dev>
References: <434311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434311/commits/f7770ed60948093f5f6800aabada9b464c0923db
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplemoji/package.nix        | 131 ++++++++++++++++++
 .../by-name/si/simplemoji/skia-externals.json |  42 ++++++
 2 files changed, 173 insertions(+)
 create mode 100644 pkgs/by-name/si/simplemoji/package.nix
 create mode 100644 pkgs/by-name/si/simplemoji/skia-externals.json

diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
new file mode 100644
index 000000000000..bbad5ef684b9
--- /dev/null
+++ b/pkgs/by-name/si/simplemoji/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  rustPlatform,
+  clangStdenv,
+  fetchFromGitHub,
+  linkFarm,
+  fetchgit,
+  runCommand,
+  gn,
+  libiconv,
+  ninja,
+  nix-update-script,
+  makeWrapper,
+  pkg-config,
+  python3,
+  removeReferencesTo,
+  cctools,
+  fontconfig,
+  stdenv,
+  libglvnd,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxext,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  enableWayland ? stdenv.hostPlatform.isLinux,
+  versionCheckHook,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
+  pname = "simplemoji";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "SergioRibera";
+    repo = "simplemoji";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-51/eBJXmx+QC0uKP7dzB6OUErPtdL+CxV3As0hh3h/E=";
+  };
+
+  cargoHash = "sha256-AZOnHghxhZgmjkL8W7wm7qC4zpJ/3HvyaItScAeVVdo=";
+
+  env = {
+    SKIA_SOURCE_DIR =
+      let
+        repo = fetchFromGitHub {
+          owner = "rust-skia";
+          repo = "skia";
+          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
+          tag = "m142-0.89.1";
+          hash = "sha256-J7mBQ124/dODxX6MsuMW1NHizCMATAqdSzwxpP2afgk=";
+        };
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
+
+    SKIA_GN_COMMAND = "${gn}/bin/gn";
+    SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    python3 # skia
+    removeReferencesTo
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+    cctools.libtool
+  ];
+
+  buildInputs = [
+    libxcb
+    fontconfig
+    libx11
+    rustPlatform.bindgenHook
+  ];
+
+  postFixup =
+    let
+      libPath = lib.makeLibraryPath (
+        [
+          libglvnd
+          libxkbcommon
+          libxcursor
+          libxext
+          libxrandr
+          libxi
+        ]
+        ++ lib.optionals enableWayland [ wayland ]
+      );
+    in
+    ''
+      # library skia embeds the path to its sources
+      remove-references-to -t "$SKIA_SOURCE_DIR" \
+        $out/bin/simplemoji
+
+      wrapProgram $out/bin/simplemoji \
+        --prefix LD_LIBRARY_PATH : ${libPath}
+    '';
+
+  disallowedReferences = [ finalAttrs.env.SKIA_SOURCE_DIR ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast Application for look your amazing emojis written in Rust";
+    mainProgram = "simplemoji";
+    homepage = "https://github.com/SergioRibera/simplemoji";
+    changelog = "https://github.com/SergioRibera/simplemoji/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sergioribera
+    ];
+  };
+})
diff --git a/pkgs/by-name/si/simplemoji/skia-externals.json b/pkgs/by-name/si/simplemoji/skia-externals.json
new file mode 100644
index 000000000000..a593bc4300cf
--- /dev/null
+++ b/pkgs/by-name/si/simplemoji/skia-externals.json
@@ -0,0 +1,42 @@
+{
+  "expat": {
+    "url": "https://chromium.googlesource.com/external/github.com/libexpat/libexpat.git",
+    "rev": "8e49998f003d693213b538ef765814c7d21abada",
+    "sha256": "sha256-zP2kiB4nyLi0/I8OsRhxKG0qRGPe2ALLQ+HHfqlBJ6Y="
+  },
+  "libjpeg-turbo": {
+    "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git",
+    "rev": "e14cbfaa85529d47f9f55b0f104a579c1061f9ad",
+    "sha256": "sha256-Ig+tmprZDvlf/M72/DTar2pbxat9ZElgSqdXdoM0lPs="
+  },
+  "icu": {
+    "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
+    "rev": "364118a1d9da24bb5b770ac3d762ac144d6da5a4",
+    "sha256": "sha256-frsmwYMiFixEULsE91x5+p98DvkyC0s0fNupqjoRnvg="
+  },
+  "zlib": {
+    "url": "https://chromium.googlesource.com/chromium/src/third_party/zlib",
+    "rev": "646b7f569718921d7d4b5b8e22572ff6c76f2596",
+    "sha256": "sha256-jNj6SuTZ5/a7crtYhxW3Q/TlfRMNMfYIVxDlr7bYdzQ="
+  },
+  "harfbuzz": {
+    "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
+    "rev": "08b52ae2e44931eef163dbad71697f911fadc323",
+    "sha256": "sha256-sP9FQLUEgTZFlvfYqSZnzZqBMxVotzD0FKKsu3/OdUw="
+  },
+  "wuffs": {
+    "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
+    "rev": "e3f919ccfe3ef542cfc983a82146070258fb57f8",
+    "sha256": "sha256-373d2F/STcgCHEq+PO+SCHrKVOo6uO1rqqwRN5eeBCw="
+  },
+  "libpng": {
+    "url": "https://skia.googlesource.com/third_party/libpng.git",
+    "rev": "ed217e3e601d8e462f7fd1e04bed43ac42212429",
+    "sha256": "sha256-Mo1M8TuVaoSIb7Hy2u6zgjZ1DKgpmgNmGRP6dGg/aTs="
+  },
+  "vulkanmemoryallocator": {
+    "url": "https://skia.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
+    "rev": "a6bfc237255a6bac1513f7c1ebde6d8aed6b5191",
+    "sha256": "sha256-urUebQaPTgCECmm4Espri1HqYGy0ueAqTBu/VSiX/8I="
+  }
+}
