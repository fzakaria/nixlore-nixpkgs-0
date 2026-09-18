From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ags: drop
Date: Fri, 18 Sep 2026 15:46:31 +0000
Message-ID: <564635.patch.9870b9890ca3@nixpkgs.nixlore.dev>
In-Reply-To: <564635@nixpkgs.nixlore.dev>
References: <564635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564635/commits/9870b9890ca3c65189651a6af983c33fe88f457a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/ags/bundle.nix  |  85 ------------------------
 pkgs/by-name/ag/ags/package.nix | 113 --------------------------------
 pkgs/top-level/aliases.nix      |   1 +
 3 files changed, 1 insertion(+), 198 deletions(-)
 delete mode 100644 pkgs/by-name/ag/ags/bundle.nix
 delete mode 100644 pkgs/by-name/ag/ags/package.nix

diff --git a/pkgs/by-name/ag/ags/bundle.nix b/pkgs/by-name/ag/ags/bundle.nix
deleted file mode 100644
index 7609fd51e248..000000000000
--- a/pkgs/by-name/ag/ags/bundle.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  ags,
-  astal,
-  dart-sass,
-  fzf,
-  gjs,
-  gnused,
-  gobject-introspection,
-  gtk3,
-  gtk4-layer-shell,
-  stdenvNoCC,
-  wrapGAppsHook3,
-  wrapGAppsHook4,
-}:
-{
-  entry ? "app.ts",
-  dependencies ? [ ],
-  enableGtk4 ? false,
-  ...
-}@attrs:
-stdenvNoCC.mkDerivation (
-  finalAttrs:
-  attrs
-  // {
-    nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [
-      (ags.override { extraPackages = dependencies; })
-      gnused
-      gobject-introspection
-      (if enableGtk4 then wrapGAppsHook4 else wrapGAppsHook3)
-    ];
-
-    buildInputs =
-      (attrs.buildInputs or [ ])
-      ++ dependencies
-      ++ [
-        gjs
-        astal.astal4
-        astal.astal3
-        astal.io
-      ];
-
-    preFixup = ''
-      gappsWrapperArgs+=(
-        --prefix PATH : ${
-          lib.makeBinPath (
-            dependencies
-            ++ [
-              dart-sass
-              fzf
-              gtk3
-            ]
-          )
-        }
-      )
-    ''
-    + lib.optionalString enableGtk4 ''
-      gappsWrapperArgs+=(
-        --set LD_PRELOAD "${gtk4-layer-shell}/lib/libgtk4-layer-shell.so"
-      )
-    ''
-    + (attrs.preFixup or "");
-
-    installPhase =
-      let
-        outBin = "$out/bin/${finalAttrs.pname}";
-      in
-      # bash
-      ''
-        runHook preInstall
-
-        mkdir -p "$out/bin" "$out/share"
-        cp -r ./* "$out/share"
-        ags bundle "${entry}" "${outBin}" -d "SRC='$out/share'"
-
-        chmod +x "${outBin}"
-
-        if ! head -n 1 "${outBin}" | grep -q "^#!"; then
-          sed -i '1i #!${gjs}/bin/gjs -m' "${outBin}"
-        fi
-
-        runHook postInstall
-      '';
-  }
-)
diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
deleted file mode 100644
index 6db1aab7991b..000000000000
--- a/pkgs/by-name/ag/ags/package.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  astal,
-  blueprint-compiler,
-  buildGoModule,
-  callPackage,
-  dart-sass,
-  symlinkJoin,
-  fetchFromGitHub,
-  gjs,
-  glib,
-  gobject-introspection,
-  gtk4-layer-shell,
-  installShellFiles,
-  nix-update-script,
-  nodejs,
-  stdenv,
-  wrapGAppsHook3,
-
-  extraPackages ? [ ],
-}:
-buildGoModule (finalAttrs: {
-  pname = "ags";
-  version = "2.3.0";
-
-  src = fetchFromGitHub {
-    owner = "Aylur";
-    repo = "ags";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GLyNtU9A2VN22jNRHZ2OXuFfTJLh8uEVVt+ftsKUX0c=";
-  };
-
-  vendorHash = "sha256-Pw6UNT5YkDVz4HcH7b5LfOg+K3ohrBGPGB9wYGAQ9F4=";
-  proxyVendor = true;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.astalGjs=${astal.gjs}/share/astal/gjs"
-    "-X main.gtk4LayerShell=${gtk4-layer-shell}/lib/libgtk4-layer-shell.so"
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-    installShellFiles
-  ];
-
-  buildInputs = extraPackages ++ [
-    glib
-    astal.io
-    astal.astal3
-    astal.astal4
-    gobject-introspection # needed for type generation
-  ];
-
-  preFixup =
-    let
-      # git files are usually in `dev` output.
-      # `propagatedBuildInputs` are also available in the gjs runtime
-      # so we also want to generate types for these.
-      depsOf = pkg: [ (pkg.dev or pkg) ] ++ (map depsOf (pkg.propagatedBuildInputs or [ ]));
-      girDirs = symlinkJoin {
-        name = "gir-dirs";
-        paths = lib.flatten (map depsOf finalAttrs.buildInputs);
-      };
-    in
-    ''
-      gappsWrapperArgs+=(
-        --prefix EXTRA_GIR_DIRS : "${girDirs}/share/gir-1.0"
-        --prefix PATH : "${
-          lib.makeBinPath (
-            [
-              gjs
-              nodejs
-              dart-sass
-              blueprint-compiler
-              astal.io
-            ]
-            ++ extraPackages
-          )
-        }"
-      )
-    '';
-
-  postInstall =
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
-      # bash
-      ''
-        installShellCompletion \
-          --cmd ags \
-          --bash <($out/bin/ags completion bash) \
-          --fish <($out/bin/ags completion fish) \
-          --zsh <($out/bin/ags completion zsh)
-      '';
-
-  passthru = {
-    bundle = callPackage ./bundle.nix { };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Scaffolding CLI for Astal widget system";
-    homepage = "https://github.com/Aylur/ags";
-    changelog = "https://github.com/Aylur/ags/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      johnrtitor
-    ];
-    mainProgram = "ags";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 75a7c3988dde..4bf71234e00a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -288,6 +288,7 @@ mapAliases {
   afterstep = throw "'afterstep' has been removed as it was unmaintained upstream and depends on the deprecated GTK2 engine."; # Added 2026-07-23
   afuse = throw "'afuse' has been removed as it is unmaintained upstream, and depends on fuse2, which is deprecated"; # Added 2026-05-05
   agrep = throw "'agrep' has been removed due to lack of upstream maintenance. Consider using 'tre' or 'ugrep' instead."; # Added 2025-12-28
+  ags = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
   ags_1 = throw "'ags' and 'astal' ecosystem is no longer packaged in nixpkgs, use upstream flake instead."; # Added 2026-09-18
   ahoviewer = throw "'ahoviewer' has been removed as it was unmaintained upstream and the packaged version depended on the deprecated gtk2 via gtkmm2"; # Added 2026-08-09
   akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
