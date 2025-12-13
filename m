From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-kra-ora-thumbnailer: init at 1.4
Date: Sat, 13 Dec 2025 23:24:47 +0000
Message-ID: <470562.patch.8a126d2c92a8@nixpkgs.nixlore.dev>
In-Reply-To: <470562@nixpkgs.nixlore.dev>
References: <470562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470562/commits/8a126d2c92a81c7141926b58b4f61d329613ccfa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-kra-ora-thumbnailer/package.nix  | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-kra-ora-thumbnailer/package.nix

diff --git a/pkgs/by-name/gn/gnome-kra-ora-thumbnailer/package.nix b/pkgs/by-name/gn/gnome-kra-ora-thumbnailer/package.nix
new file mode 100644
index 000000000000..484e4eeb87d1
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-kra-ora-thumbnailer/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  gnome-common,
+  intltool,
+  libarchive,
+  gdk-pixbuf,
+  autoreconfHook,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-kra-ora-thumbnailer";
+  version = "1.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gnome-kra-ora-thumbnailer";
+    tag = finalAttrs.version;
+    hash = "sha256-zyEX8vOn8Gdt3B8sx3oXcRUpm2h2use4CUKsWqaqbaw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    intltool
+    autoreconfHook
+    pkg-config
+    gnome-common
+  ];
+
+  buildInputs = [
+    libarchive
+    gdk-pixbuf
+  ];
+
+  meta = {
+    description = "Thumbnailer for Krita and MyPaint images";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-kra-ora-thumbnailer/-/blob/${finalAttrs.src.tag}?ref_type=tags";
+    changelog = "https://gitlab.gnome.org/GNOME/gnome-kra-ora-thumbnailer/-/blob/${finalAttrs.src.tag}/NEWS?ref_type=tags";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = lib.platforms.linux;
+  };
+})
