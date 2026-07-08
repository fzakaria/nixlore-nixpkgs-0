From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Revert "cosmic-app-library: fix naming to cosmic-app-library"
Date: Wed, 08 Jul 2026 07:12:28 +0000
Message-ID: <539492.patch.9d0012f1e24e@nixpkgs.nixlore.dev>
In-Reply-To: <539492@nixpkgs.nixlore.dev>
References: <539492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539492/commits/9d0012f1e24eb875efc1d3a52f943237fdcdf1da
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 954f08f4aaf5e6aae1d9141a14f0403c6e6d28fe.
---
 .../services/desktop-managers/cosmic.nix      |  2 +-
 .../by-name/co/cosmic-app-library/package.nix | 72 -------------------
 pkgs/by-name/co/cosmic-applibrary/package.nix | 72 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 4 files changed, 73 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/co/cosmic-app-library/package.nix
 create mode 100644 pkgs/by-name/co/cosmic-applibrary/package.nix

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 35ea9b4a6b28..c780a5164922 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -20,7 +20,7 @@ let
     with pkgs;
     [
       cosmic-applets
-      cosmic-app-library
+      cosmic-applibrary
       cosmic-bg
       cosmic-comp
       cosmic-files
diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
deleted file mode 100644
index e75829d8b511..000000000000
--- a/pkgs/by-name/co/cosmic-app-library/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  rustPlatform,
-  libcosmicAppHook,
-  just,
-  nix-update-script,
-  nixosTests,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "cosmic-applibrary";
-  version = "1.2.0";
-
-  # nixpkgs-update: no auto update
-  src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "cosmic-applibrary";
-    tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-TZncRQer4lXunUwdQ2xDP3DmF5B7UmfhSQvEwVodc98=";
-  };
-
-  cargoHash = "sha256-qGx/3w78mgIMqRo1wJA+ULFHWdNW2LKe2Sej4f9KbVs=";
-
-  separateDebugInfo = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    just
-    libcosmicAppHook
-  ];
-
-  dontUseJustBuild = true;
-  dontUseJustCheck = true;
-
-  justFlags = [
-    "--set"
-    "prefix"
-    (placeholder "out")
-    "--set"
-    "cargo-target-dir"
-    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
-  ];
-
-  passthru = {
-    tests = {
-      inherit (nixosTests)
-        cosmic
-        cosmic-autologin
-        cosmic-noxwayland
-        cosmic-autologin-noxwayland
-        ;
-    };
-
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "epoch-(.*)"
-      ];
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/pop-os/cosmic-applibrary";
-    description = "Application Template for the COSMIC Desktop Environment";
-    license = lib.licenses.gpl3Only;
-    teams = [ lib.teams.cosmic ];
-    platforms = lib.platforms.linux;
-    mainProgram = "cosmic-app-library";
-  };
-})
diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
new file mode 100644
index 000000000000..e75829d8b511
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  rustPlatform,
+  libcosmicAppHook,
+  just,
+  nix-update-script,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-applibrary";
+  version = "1.2.0";
+
+  # nixpkgs-update: no auto update
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "cosmic-applibrary";
+    tag = "epoch-${finalAttrs.version}";
+    hash = "sha256-TZncRQer4lXunUwdQ2xDP3DmF5B7UmfhSQvEwVodc98=";
+  };
+
+  cargoHash = "sha256-qGx/3w78mgIMqRo1wJA+ULFHWdNW2LKe2Sej4f9KbVs=";
+
+  separateDebugInfo = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    just
+    libcosmicAppHook
+  ];
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "cargo-target-dir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  passthru = {
+    tests = {
+      inherit (nixosTests)
+        cosmic
+        cosmic-autologin
+        cosmic-noxwayland
+        cosmic-autologin-noxwayland
+        ;
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "epoch-(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/pop-os/cosmic-applibrary";
+    description = "Application Template for the COSMIC Desktop Environment";
+    license = lib.licenses.gpl3Only;
+    teams = [ lib.teams.cosmic ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cosmic-app-library";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b87bea7e4159..f64f2c5e6001 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -550,7 +550,6 @@ mapAliases {
   cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
   corepack_latest = throw "'corepack_latest' has been removed, use 'corepack.override { nodejs-slim = pkgs.nodejs-slim_latest; }' instead"; # Added 2025-10-25
   coreth = throw "'coreth' has been moved to 'avalanchego' by upstream"; # Added 2026-01-15
-  cosmic-applibrary = warnAlias "'cosmic-applibrary' has been renamed to 'cosmic-app-library'" cosmic-app-library; # Added 2026-07-01
   cosmic-tasks = throw "'cosmic-tasks' has been renamed to/replaced by 'tasks'"; # Converted to throw 2025-10-27
   cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
   cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
