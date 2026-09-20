From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tabbed: move to by-name
Date: Sun, 20 Sep 2026 18:10:57 +0000
Message-ID: <565300.patch.aa843bcbef9f@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/aa843bcbef9f95103a8dc0ce115a06d8d67c1cb5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../window-managers/tabbed/default.nix        | 45 -------------------
 pkgs/by-name/ta/tabbed/package.nix            | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ---
 3 files changed, 45 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/tabbed/default.nix
 create mode 100644 pkgs/by-name/ta/tabbed/package.nix

diff --git a/pkgs/applications/window-managers/tabbed/default.nix b/pkgs/applications/window-managers/tabbed/default.nix
deleted file mode 100644
index d1fb089ca0f1..000000000000
--- a/pkgs/applications/window-managers/tabbed/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  xorgproto,
-  libx11,
-  libxft,
-  customConfig ? null,
-  patches ? [ ],
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tabbed";
-  version = "0.9";
-
-  src = fetchgit {
-    url = "https://git.suckless.org/tabbed";
-    rev = finalAttrs.version;
-    hash = "sha256-IpFbkyNNzMtESjpQNFOUdE6Tl+ezJN85T71Cm7bqljo=";
-  };
-
-  inherit patches;
-
-  postPatch = lib.optionalString (customConfig != null) ''
-    cp ${builtins.toFile "config.h" customConfig} ./config.h
-  '';
-
-  buildInputs = [
-    xorgproto
-    libx11
-    libxft
-  ];
-
-  makeFlags = [ "CC:=$(CC)" ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    homepage = "https://tools.suckless.org/tabbed";
-    description = "Simple generic tabbed fronted to xembed aware applications";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ta/tabbed/package.nix b/pkgs/by-name/ta/tabbed/package.nix
new file mode 100644
index 000000000000..d1fb089ca0f1
--- /dev/null
+++ b/pkgs/by-name/ta/tabbed/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  xorgproto,
+  libx11,
+  libxft,
+  customConfig ? null,
+  patches ? [ ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tabbed";
+  version = "0.9";
+
+  src = fetchgit {
+    url = "https://git.suckless.org/tabbed";
+    rev = finalAttrs.version;
+    hash = "sha256-IpFbkyNNzMtESjpQNFOUdE6Tl+ezJN85T71Cm7bqljo=";
+  };
+
+  inherit patches;
+
+  postPatch = lib.optionalString (customConfig != null) ''
+    cp ${builtins.toFile "config.h" customConfig} ./config.h
+  '';
+
+  buildInputs = [
+    xorgproto
+    libx11
+    libxft
+  ];
+
+  makeFlags = [ "CC:=$(CC)" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://tools.suckless.org/tabbed";
+    description = "Simple generic tabbed fronted to xembed aware applications";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d9da0f3e86d..9365edebdace 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9119,12 +9119,6 @@ with pkgs;
 
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
-  tabbed = callPackage ../applications/window-managers/tabbed {
-    # if you prefer a custom config, write the config.h in tabbed.config.h
-    # and enable
-    # customConfig = builtins.readFile ./tabbed.config.h;
-  };
-
   taffybar = callPackage ../applications/window-managers/taffybar {
     inherit (haskellPackages) ghcWithPackages taffybar;
   };
