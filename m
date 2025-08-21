From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] cups-pk-helper: move to by-name
Date: Thu, 21 Aug 2025 16:51:21 +0000
Message-ID: <435614.patch.f881edd2302b@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/f881edd2302b954fc745effb1f1783391bbcd2d3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-pk-helper/package.nix | 47 ++++++++++++++++++++++
 pkgs/misc/cups/cups-pk-helper.nix          | 47 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-pk-helper/package.nix
 delete mode 100644 pkgs/misc/cups/cups-pk-helper.nix

diff --git a/pkgs/by-name/cu/cups-pk-helper/package.nix b/pkgs/by-name/cu/cups-pk-helper/package.nix
new file mode 100644
index 000000000000..ede219235422
--- /dev/null
+++ b/pkgs/by-name/cu/cups-pk-helper/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  intltool,
+  pkg-config,
+  glib,
+  polkit,
+  cups,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation rec {
+  version = "0.2.6";
+  pname = "cups-pk-helper";
+
+  src = fetchurl {
+    url = "https://www.freedesktop.org/software/cups-pk-helper/releases/cups-pk-helper-${version}.tar.xz";
+    sha256 = "0a52jw6rm7lr5nbyksiia0rn7sasyb5cjqcb95z1wxm2yprgi6lm";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+  ];
+  buildInputs = [
+    glib
+    polkit
+    cups
+  ];
+
+  patches = [
+    # Don't use etc/dbus-1/system.d
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/cups-pk-helper/cups-pk-helper/merge_requests/2.patch";
+      sha256 = "1kamhr5kn8c1y0q8xbip0fgr7maf3dyddlvab4n0iypk7rwwikl0";
+    })
+  ];
+
+  meta = with lib; {
+    description = "PolicyKit helper to configure cups with fine-grained privileges";
+    homepage = "https://www.freedesktop.org/wiki/Software/cups-pk-helper/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/misc/cups/cups-pk-helper.nix b/pkgs/misc/cups/cups-pk-helper.nix
deleted file mode 100644
index ede219235422..000000000000
--- a/pkgs/misc/cups/cups-pk-helper.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  intltool,
-  pkg-config,
-  glib,
-  polkit,
-  cups,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.2.6";
-  pname = "cups-pk-helper";
-
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/cups-pk-helper/releases/cups-pk-helper-${version}.tar.xz";
-    sha256 = "0a52jw6rm7lr5nbyksiia0rn7sasyb5cjqcb95z1wxm2yprgi6lm";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-  buildInputs = [
-    glib
-    polkit
-    cups
-  ];
-
-  patches = [
-    # Don't use etc/dbus-1/system.d
-    (fetchpatch {
-      url = "https://gitlab.freedesktop.org/cups-pk-helper/cups-pk-helper/merge_requests/2.patch";
-      sha256 = "1kamhr5kn8c1y0q8xbip0fgr7maf3dyddlvab4n0iypk7rwwikl0";
-    })
-  ];
-
-  meta = with lib; {
-    description = "PolicyKit helper to configure cups with fine-grained privileges";
-    homepage = "https://www.freedesktop.org/wiki/Software/cups-pk-helper/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 712827fb410f..d91bd0710c74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15314,8 +15314,6 @@ with pkgs;
 
   cups-filters = callPackage ../misc/cups/filters.nix { };
 
-  cups-pk-helper = callPackage ../misc/cups/cups-pk-helper.nix { };
-
   foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix {
     withNonfreeDb = true;
   };
