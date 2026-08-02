From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] greybird: Revert removal and remove GTK2
Date: Sun, 02 Aug 2026 00:47:09 +0000
Message-ID: <548282.patch.8b81a43fd9a0@nixpkgs.nixlore.dev>
In-Reply-To: <548282@nixpkgs.nixlore.dev>
References: <548282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548282/commits/8b81a43fd9a0c8e99451bc9ed7f7c91b0ecad445
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mostly reverts commit f2690890bd925de60efc0c221e1bc62e72d82aa3.
---
 pkgs/by-name/gr/greybird/package.nix | 50 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 -
 2 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gr/greybird/package.nix

diff --git a/pkgs/by-name/gr/greybird/package.nix b/pkgs/by-name/gr/greybird/package.nix
new file mode 100644
index 000000000000..0b8443990e49
--- /dev/null
+++ b/pkgs/by-name/gr/greybird/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  meson,
+  ninja,
+  pkg-config,
+  sassc,
+  librsvg,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "greybird";
+  version = "3.23.4";
+
+  src = fetchFromGitHub {
+    owner = "shimmerproject";
+    repo = "greybird";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-De8y+LRQ26UKrUECLCcbCg7p9Z+aRssQ/7YzegAUPw4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gdk-pixbuf
+    glib
+    meson
+    ninja
+    pkg-config
+    sassc
+  ];
+
+  buildInputs = [
+    librsvg
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Desktop suite for Xfce";
+    homepage = "https://github.com/shimmerproject/Greybird";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.xfce ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 21047e6f24c9..2b0eb4ee6458 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1035,7 +1035,6 @@ mapAliases {
   graphia = throw "'graphia' has been removed due to being unmaintained and broken"; # Added 2026-05-05
   graphite-gtk-theme = throw "'graphite-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
-  greybird = throw "'greybird' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grip = throw "'grip' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-07-30
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
