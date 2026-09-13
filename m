From: "Dr. Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-workspace-icons: fix typo in package folder name
Date: Sun, 13 Sep 2026 11:27:40 +0000
Message-ID: <562860.patch.10dec96e903e@nixpkgs.nixlore.dev>
In-Reply-To: <562860@nixpkgs.nixlore.dev>
References: <562860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562860/commits/10dec96e903e2266d54e5a99515ed6c7dcee8343
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 51 +++++++++++++++++++
 .../package.nix                               | 51 -------------------
 2 files changed, 51 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
 delete mode 100644 pkgs/by-name/co/cosmic-ext-applett-workspace-icons/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix b/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
new file mode 100644
index 000000000000..28a88823b0c1
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-applet-workspace-icons/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libcosmicAppHook,
+  just,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-applet-workspace-icons";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "crocodile";
+    repo = "cosmic-ext-applet-workspace-icons";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gJfT7GpTRVlSJVHnEm4ezaWmJpObVz3Sjkd0ELYZQU4=";
+  };
+
+  cargoHash = "sha256-fuCmcnGKY/AjovGSBbrnifXY6iiWyXaPM0YmSqn2P4E=";
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    just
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
+    "targetdir"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Workspace Icons is a COSMIC panel applet that adds application icons to numbered workspaces.";
+    homepage = "https://github.com/crocodile/cosmic-ext-applet-workspace-icons";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-applet-workspace-icons";
+    maintainers = [ lib.maintainers.berrij ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/co/cosmic-ext-applett-workspace-icons/package.nix b/pkgs/by-name/co/cosmic-ext-applett-workspace-icons/package.nix
deleted file mode 100644
index 28a88823b0c1..000000000000
--- a/pkgs/by-name/co/cosmic-ext-applett-workspace-icons/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  libcosmicAppHook,
-  just,
-  nix-update-script,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "cosmic-ext-applet-workspace-icons";
-  version = "1.2.0";
-
-  __structuredAttrs = true;
-  src = fetchFromGitHub {
-    owner = "crocodile";
-    repo = "cosmic-ext-applet-workspace-icons";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-gJfT7GpTRVlSJVHnEm4ezaWmJpObVz3Sjkd0ELYZQU4=";
-  };
-
-  cargoHash = "sha256-fuCmcnGKY/AjovGSBbrnifXY6iiWyXaPM0YmSqn2P4E=";
-
-  nativeBuildInputs = [
-    libcosmicAppHook
-    just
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
-    "targetdir"
-    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Workspace Icons is a COSMIC panel applet that adds application icons to numbered workspaces.";
-    homepage = "https://github.com/crocodile/cosmic-ext-applet-workspace-icons";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "cosmic-ext-applet-workspace-icons";
-    maintainers = [ lib.maintainers.berrij ];
-    platforms = lib.platforms.linux;
-  };
-})
