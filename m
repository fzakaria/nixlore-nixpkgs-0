From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] saldo: rename from banking
Date: Fri, 29 Aug 2025 23:00:35 +0000
Message-ID: <438417.patch.17d0d3529910@nixpkgs.nixlore.dev>
In-Reply-To: <438417@nixpkgs.nixlore.dev>
References: <438417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438417/commits/17d0d352991095f70411c5d3633ade4f40dbebac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banking/package.nix | 69 -----------------------------
 pkgs/by-name/sa/saldo/package.nix   | 69 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 70 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/ba/banking/package.nix
 create mode 100644 pkgs/by-name/sa/saldo/package.nix

diff --git a/pkgs/by-name/ba/banking/package.nix b/pkgs/by-name/ba/banking/package.nix
deleted file mode 100644
index cf19bad0f9e7..000000000000
--- a/pkgs/by-name/ba/banking/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  python3,
-  appstream-glib,
-  desktop-file-utils,
-  glib,
-  libxml2,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  gobject-introspection,
-  libadwaita,
-  librsvg,
-  gtk4,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "banking";
-  version = "0.6.0";
-  format = "other";
-
-  src = fetchFromGitLab {
-    owner = "tabos";
-    repo = "banking";
-    rev = version;
-    hash = "sha256-x/um40sRD58d5LuuJlyietCV1Rw4H5VSO0I3ZwD5kO8=";
-  };
-
-  postPatch = ''
-    patchShebangs meson_post_conf.py meson_post_install.py
-  '';
-
-  nativeBuildInputs = [
-    appstream-glib # for appstream-util
-    desktop-file-utils # for desktop-file-validate
-    glib # for glib-compile-resources
-    libxml2 # for xmllint
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    gobject-introspection
-    gtk4 # for gtk4-update-icon-cache
-  ];
-
-  buildInputs = [
-    libadwaita
-    librsvg
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    cryptography
-    fints
-    mt-940
-    onetimepad
-    pygobject3
-    schwifty
-  ];
-
-  meta = with lib; {
-    description = "Banking application for small screens";
-    homepage = "https://tabos.gitlab.io/projects/banking/";
-    license = licenses.gpl3Plus;
-    mainProgram = "org.tabos.banking";
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/by-name/sa/saldo/package.nix b/pkgs/by-name/sa/saldo/package.nix
new file mode 100644
index 000000000000..77db57392ac5
--- /dev/null
+++ b/pkgs/by-name/sa/saldo/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3,
+  appstream-glib,
+  desktop-file-utils,
+  glib,
+  libxml2,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gobject-introspection,
+  libadwaita,
+  librsvg,
+  gtk4,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "saldo";
+  version = "0.6.0";
+  pyproject = false;
+
+  src = fetchFromGitLab {
+    owner = "tabos";
+    repo = "saldo";
+    tag = version;
+    hash = "sha256-x/um40sRD58d5LuuJlyietCV1Rw4H5VSO0I3ZwD5kO8=";
+  };
+
+  postPatch = ''
+    patchShebangs meson_post_conf.py meson_post_install.py
+  '';
+
+  nativeBuildInputs = [
+    appstream-glib # for appstream-util
+    desktop-file-utils # for desktop-file-validate
+    glib # for glib-compile-resources
+    libxml2 # for xmllint
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gobject-introspection
+    gtk4 # for gtk4-update-icon-cache
+  ];
+
+  buildInputs = [
+    libadwaita
+    librsvg
+  ];
+
+  dependencies = with python3.pkgs; [
+    cryptography
+    fints
+    mt-940
+    onetimepad
+    pygobject3
+    schwifty
+  ];
+
+  meta = with lib; {
+    description = "Banking application for small screens";
+    homepage = "https://www.tabos.org/projects/saldo/";
+    license = licenses.gpl3Plus;
+    mainProgram = "org.tabos.banking";
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ec6633dcd4c9..c1e349b635b3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -500,6 +500,7 @@ mapAliases {
   badtouch = authoscope; # Project was renamed, added 20210626
   badwolf = throw "'badwolf' has been removed due to being unmaintained"; # Added 2025-04-15
   baget = throw "'baget' has been removed due to being unmaintained";
+  banking = saldo; # added 2025-08-29
   base16-builder = throw "'base16-builder' has been removed due to being unmaintained"; # Added 2025-06-03
   baserow = throw "baserow has been removed, due to lack of maintenance"; # Added 2025-08-02
   bashInteractive_5 = throw "'bashInteractive_5' has been renamed to/replaced by 'bashInteractive'"; # Converted to throw 2024-10-17
