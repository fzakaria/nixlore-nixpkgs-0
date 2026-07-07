From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cosmic-app-library: fix naming to cosmic-app-library
Date: Tue, 07 Jul 2026 15:12:00 +0000
Message-ID: <539305.patch.8ca349a45313@nixpkgs.nixlore.dev>
In-Reply-To: <539305@nixpkgs.nixlore.dev>
References: <539305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539305/commits/8ca349a453138e4880ad1858f2806db8025bbebf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kajus Naujokaitis <kajusn@gmail.com>
(cherry picked from commit bdc1db11ddda2189c6245c44b56c0ef7a3a3e1a5)
---
 .../services/desktop-managers/cosmic.nix      |  2 +-
 .../by-name/co/cosmic-app-library/package.nix | 72 +++++++++++++++++++
 pkgs/by-name/co/cosmic-applibrary/package.nix | 72 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 74 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/co/cosmic-app-library/package.nix
 delete mode 100644 pkgs/by-name/co/cosmic-applibrary/package.nix

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index c780a5164922..35ea9b4a6b28 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -20,7 +20,7 @@ let
     with pkgs;
     [
       cosmic-applets
-      cosmic-applibrary
+      cosmic-app-library
       cosmic-bg
       cosmic-comp
       cosmic-files
diff --git a/pkgs/by-name/co/cosmic-app-library/package.nix b/pkgs/by-name/co/cosmic-app-library/package.nix
new file mode 100644
index 000000000000..2275ea9c1e56
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-app-library/package.nix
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
+  pname = "cosmic-app-library";
+  version = "1.1.0";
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
diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
deleted file mode 100644
index 87e9e75cb8cb..000000000000
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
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
-  version = "1.1.0";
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cabc64941662..8d11b3c356d9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -550,6 +550,7 @@ mapAliases {
   cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
   corepack_latest = throw "'corepack_latest' has been removed, use 'corepack.override { nodejs-slim = pkgs.nodejs-slim_latest; }' instead"; # Added 2025-10-25
   coreth = throw "'coreth' has been moved to 'avalanchego' by upstream"; # Added 2026-01-15
+  cosmic-applibrary = warnAlias "'cosmic-applibrary' has been renamed to 'cosmic-app-library'" cosmic-app-library; # Added 2026-07-01
   cosmic-tasks = throw "'cosmic-tasks' has been renamed to/replaced by 'tasks'"; # Converted to throw 2025-10-27
   cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
   cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
