From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jellyseerr: rename jellyseerr package to seerr, 2.7.3 -> 3.1.0
Date: Tue, 17 Mar 2026 18:26:21 +0000
Message-ID: <500782.patch.42d2e1ccf6e5@nixpkgs.nixlore.dev>
In-Reply-To: <500782@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782/commits/42d2e1ccf6e50d11ddc6a6523a00346e1f9456f5
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the package is being renamed, nixos module will change in
subsequent changes.

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
Signed-off-by: Nicolas Dumazet <nicdumz.commits@gmail.com>
---
 doc/release-notes/rl-2605.section.md       |   2 +
 nixos/modules/services/misc/jellyseerr.nix |   2 +-
 pkgs/by-name/je/jellyseerr/package.nix     | 104 ---------------------
 pkgs/by-name/se/seerr/package.nix          |  99 ++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |   1 +
 5 files changed, 103 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/je/jellyseerr/package.nix
 create mode 100644 pkgs/by-name/se/seerr/package.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index a66e6abcd87a..98ba8f368c8b 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -226,6 +226,8 @@
 
 - `services.taskchampion-sync-server` module have been added an option `services.taskchampion-sync-server.dynamicUser` to use systemd's DynamicUser feature. This is enabled by default when stateVersion is at least 26.05, and disabled otherwise. If you need this feature, you need to set `services.taskchampion-sync-server.dynamicUser` to `true` and migrate `/var/lib/taskchampion-sync-server` to `/var/lib/private/taskchampion-sync-server`.
 
+- Package `jellyseerr` has been renamed to `seerr` following the upstream rename.
+
 - The default packages in `services.jenkins.packages` have been dropped, since not every Jenkins installation needs any package at all. It's more reasonable to leave it empty and let users configure what they need.
 
 ## Other Notable Changes {#sec-nixpkgs-release-26.05-notable-changes}
diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
index e1276c1937bf..d475ff56fb38 100644
--- a/nixos/modules/services/misc/jellyseerr.nix
+++ b/nixos/modules/services/misc/jellyseerr.nix
@@ -12,7 +12,7 @@ in
 
   options.services.jellyseerr = {
     enable = lib.mkEnableOption "Jellyseerr, a requests manager for Jellyfin";
-    package = lib.mkPackageOption pkgs "jellyseerr" { };
+    package = lib.mkPackageOption pkgs "seerr" { };
 
     openFirewall = lib.mkOption {
       type = lib.types.bool;
diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
deleted file mode 100644
index 6cb7b8b855e4..000000000000
--- a/pkgs/by-name/je/jellyseerr/package.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  pnpm_9,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  fetchFromGitHub,
-  stdenv,
-  makeWrapper,
-  nodejs_22,
-  python3,
-  python3Packages,
-  sqlite,
-  nix-update-script,
-  nixosTests,
-}:
-
-let
-  nodejs = nodejs_22;
-  pnpm = pnpm_9.override { inherit nodejs; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jellyseerr";
-  version = "2.7.3";
-
-  src = fetchFromGitHub {
-    owner = "Fallenbagel";
-    repo = "jellyseerr";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-a3lhQ33Zb+vSu1sQjuqO3bITiQEIOVyFTecmJAhJROU=";
-  };
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-kCM6oNfBlVsjItzBDxSbeLu0+53I5XzxcerpCTEvZ0M=";
-  };
-
-  buildInputs = [ sqlite ];
-
-  nativeBuildInputs = [
-    python3
-    python3Packages.distutils
-    nodejs
-    makeWrapper
-    pnpmConfigHook
-    pnpm
-  ];
-
-  preBuild = ''
-    export npm_config_nodedir=${nodejs}
-    pushd node_modules
-    pnpm rebuild bcrypt sqlite3
-    popd
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-    CI=true pnpm prune --prod --ignore-scripts
-    rm -rf .next/cache
-
-    # Clean up broken symlinks left behind by `pnpm prune`
-    # https://github.com/pnpm/pnpm/issues/3645
-    find node_modules -xtype l -delete
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share
-    cp -r -t $out/share .next node_modules dist public package.json jellyseerr-api.yml
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    mkdir -p $out/bin
-    makeWrapper '${nodejs}/bin/node' "$out/bin/jellyseerr" \
-      --add-flags "$out/share/dist/index.js" \
-      --chdir "$out/share" \
-      --set NODE_ENV production
-  '';
-
-  passthru = {
-    inherit (nixosTests) jellyseerr;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Fork of overseerr for jellyfin support";
-    homepage = "https://github.com/Fallenbagel/jellyseerr";
-    longDescription = ''
-      Jellyseerr is a free and open source software application for managing
-      requests for your media library. It is a a fork of Overseerr built to
-      bring support for Jellyfin & Emby media servers!
-    '';
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.camillemndn ];
-    platforms = lib.platforms.linux;
-    mainProgram = "jellyseerr";
-  };
-})
diff --git a/pkgs/by-name/se/seerr/package.nix b/pkgs/by-name/se/seerr/package.nix
new file mode 100644
index 000000000000..e8d2d3f52bcb
--- /dev/null
+++ b/pkgs/by-name/se/seerr/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  fetchFromGitHub,
+  stdenv,
+  makeWrapper,
+  nodejs_22,
+  python3,
+  python3Packages,
+  sqlite,
+  nix-update-script,
+  nixosTests,
+}:
+
+let
+  nodejs = nodejs_22;
+  pnpm = pnpm_10.override { inherit nodejs; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seerr";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "seerr-team";
+    repo = "seerr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-POmxXuuxATWyNLnKKNO7W3BZ1WL0t0/0IoOpzqKs4oQ=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-p45B6hp0BsSCAeOL7miVzVMG84UW24uUf2OpbH+xQuw=";
+  };
+
+  buildInputs = [ sqlite ];
+
+  nativeBuildInputs = [
+    python3
+    python3Packages.distutils
+    nodejs
+    makeWrapper
+    pnpmConfigHook
+    pnpm
+  ];
+
+  preBuild = ''
+    export npm_config_nodedir=${nodejs}
+    pushd node_modules
+    pnpm rebuild bcrypt sqlite3
+    popd
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+    CI=true pnpm prune --prod --ignore-scripts
+    rm -rf .next/cache
+
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share
+    cp -r -t $out/share .next node_modules dist public package.json seerr-api.yml
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper '${nodejs}/bin/node' "$out/bin/seerr" \
+      --add-flags "$out/share/dist/index.js" \
+      --chdir "$out/share" \
+      --set NODE_ENV production
+  '';
+
+  passthru = {
+    inherit (nixosTests) seerr;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Open-source media request and discovery manager for Jellyfin, Plex, and Emby";
+    homepage = "https://github.com/seerr-team/seerr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ camillemndn ];
+    platforms = lib.platforms.linux;
+    mainProgram = "seerr";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9718610bf171..9eae7cbd6793 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -953,6 +953,7 @@ mapAliases {
   jdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
   jdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
   jellyfin-media-player = jellyfin-desktop; # Added 2025-12-14
+  jellyseerr = warnAlias "'jellyseerr' has been renamed to 'seerr'" seerr; # Added 2026-03-17
   jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintenance upstream."; # Added 2025-11-20
   jhentai = throw "'jhentai' has been removed, as it is unmaintained"; # Added 2026-01-25
   jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
