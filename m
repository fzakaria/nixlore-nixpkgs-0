From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonusmix: drop
Date: Wed, 27 Aug 2025 01:11:10 +0000
Message-ID: <437355.patch.55b03be62266@nixpkgs.nixlore.dev>
In-Reply-To: <437355@nixpkgs.nixlore.dev>
References: <437355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437355/commits/55b03be62266f321aa4b32311a9fa05131960877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has no maintainer. The upstream maintainers no longer have the capacity to maintain it. https://codeberg.org/sonusmix/sonusmix/issues/73
---
 pkgs/by-name/so/sonusmix/package.nix | 50 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/so/sonusmix/package.nix

diff --git a/pkgs/by-name/so/sonusmix/package.nix b/pkgs/by-name/so/sonusmix/package.nix
deleted file mode 100644
index 7926058f2c75..000000000000
--- a/pkgs/by-name/so/sonusmix/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitea,
-  pkg-config,
-  glib,
-  gtk4,
-  pipewire,
-  dbus,
-  wrapGAppsHook4,
-  autoPatchelfHook,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "sonusmix";
-  version = "0.1.1";
-  doCheck = false;
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "sonusmix";
-    repo = "sonusmix";
-    rev = "v${version}";
-    hash = "sha256-vqbYJuErghSsvkFccLFUYuf1Dsg17tCBhF4/NLcba/E=";
-  };
-
-  cargoHash = "sha256-KiCJ8XOU5qnO0zB1K7XBTx35WWUpAmqPFkNZOIgwLA0=";
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-    wrapGAppsHook4
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    pipewire
-    dbus
-  ];
-
-  meta = {
-    description = "Next-gen Pipewire audio routing tool";
-    homepage = "https://codeberg.org/sonusmix/sonusmix";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "sonusmix";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..669bded9774a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2142,6 +2142,7 @@ mapAliases {
   space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
   spatialite_gui = throw "spatialite_gui has been renamed to spatialite-gui"; # Added 2025-01-12
   spatialite_tools = throw "spatialite_tools has been renamed to spatialite-tools"; # Added 2025-02-06
+  sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
 
   # Added 2020-02-10
   sourceHanSansPackages = {
