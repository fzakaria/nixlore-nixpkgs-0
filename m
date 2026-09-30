From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plano-theme: reinit at 4.0
Date: Wed, 30 Sep 2026 02:03:23 +0000
Message-ID: <568465.patch.f1f1a4da6676@nixpkgs.nixlore.dev>
In-Reply-To: <568465@nixpkgs.nixlore.dev>
References: <568465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568465/commits/f1f1a4da6676cd4e9b15f4483b1116483b6ba3f2
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/pl/plano-theme/package.nix | 52 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 -
 2 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pl/plano-theme/package.nix

diff --git a/pkgs/by-name/pl/plano-theme/package.nix b/pkgs/by-name/pl/plano-theme/package.nix
new file mode 100644
index 000000000000..4093535008e8
--- /dev/null
+++ b/pkgs/by-name/pl/plano-theme/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  sassc,
+  fetchpatch2,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "plano-theme";
+  version = "4.0";
+
+  src = fetchFromGitHub {
+    owner = "lassekongo83";
+    repo = "plano-theme";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-slGr2nsdKng6zaVDeXWFAWKIxZbcnOLU6RH6wM0293E=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    sassc
+  ];
+
+  # Backport the gtk2 option, which is merged upstream but not in a release.
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/lassekongo83/plano-theme/commit/17c1fbc69b7dde3859623f18d429fe0c57942f9f.patch";
+      hash = "sha256-yy54gsgCBV03qC9aPplbgMVEW1DoR9wa+09JhTCrvvM=";
+    })
+  ];
+
+  # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
+  mesonFlags = [ (lib.mesonBool "gtk2" false) ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Flat theme for GNOME and Xfce";
+    homepage = "https://github.com/lassekongo83/plano-theme";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..6c5c880f049b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2093,7 +2093,6 @@ mapAliases {
   plandex = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
   plandex-server = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
   planetary_annihilation = throw "'planetary_annihilation' has been removed, as it was outdated and unmaintained in Nixpkgs"; # Added 2026-07-23
-  plano-theme = throw "'plano-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   plant-it = throw "plant-it backend was discontinued in september 2025"; # Added 2026-01-30
   plant-it-frontend = throw "plant-it-frontend has been presented as being Android-only since the server-side was discontinued in september 2025"; # Added 2026-01-30
   plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
