From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] webkit2-sharp: move to by-name
Date: Thu, 21 Aug 2025 08:34:09 +0000
Message-ID: <435514.patch.c84f5de7b1fb@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/c84f5de7b1fbb43f757a9d2af1cf6a9010a1e0b1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webkit2-sharp/package.nix     | 57 +++++++++++++++++++
 .../libraries/webkit2-sharp/default.nix       | 57 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 57 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/we/webkit2-sharp/package.nix
 delete mode 100644 pkgs/development/libraries/webkit2-sharp/default.nix

diff --git a/pkgs/by-name/we/webkit2-sharp/package.nix b/pkgs/by-name/we/webkit2-sharp/package.nix
new file mode 100644
index 000000000000..e50da66aa854
--- /dev/null
+++ b/pkgs/by-name/we/webkit2-sharp/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  autoreconfHook,
+  fetchFromGitHub,
+  gtk-sharp-3_0,
+  lib,
+  libxslt,
+  mono,
+  pkg-config,
+  webkitgtk_4_0,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "webkit2-sharp";
+  version = "a59fd76dd730432c76b12ee6347ea66567107ab9";
+
+  src = fetchFromGitHub {
+    owner = "hbons";
+    repo = "webkit2-sharp";
+    rev = version;
+    sha256 = "sha256:0a7vx81zvzn2wq4q2mqrxvlps1mqk28lm1gpfndqryxm4iiw28vc";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libxslt
+    mono
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk-sharp-3_0
+    webkitgtk_4_0
+  ];
+
+  postPatch = ''
+    # Workaround build failure with WebKitGTK 2.40.0
+    # https://github.com/hbons/webkit2-sharp/issues/6
+    substituteInPlace sources/webkit2-sharp-api.raw --replace \
+      '<field cname="parentInstance" access="public" writeable="false" readable="true" name="ParentInstance" type="GtkContainer*"/>' \
+      '<field cname="parent" access="public" writeable="false" readable="true" name="Parent" type="GtkContainer*"/>'
+  '';
+
+  ac_cv_path_MONODOCER = "no";
+  installFlags = [ "GAPIXMLDIR=/tmp/gapixml" ];
+
+  passthru = {
+    webkitgtk = webkitgtk_4_0;
+  };
+
+  meta = {
+    description = "C# bindings for WebKit 2 with GTK+ 3";
+    homepage = "https://github.com/hbons/webkit2-sharp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kevincox ];
+  };
+}
diff --git a/pkgs/development/libraries/webkit2-sharp/default.nix b/pkgs/development/libraries/webkit2-sharp/default.nix
deleted file mode 100644
index 78b89397b76d..000000000000
--- a/pkgs/development/libraries/webkit2-sharp/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  gtk-sharp-3_0,
-  lib,
-  libxslt,
-  mono,
-  pkg-config,
-  webkitgtk,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "webkit2-sharp";
-  version = "a59fd76dd730432c76b12ee6347ea66567107ab9";
-
-  src = fetchFromGitHub {
-    owner = "hbons";
-    repo = "webkit2-sharp";
-    rev = version;
-    sha256 = "sha256:0a7vx81zvzn2wq4q2mqrxvlps1mqk28lm1gpfndqryxm4iiw28vc";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    libxslt
-    mono
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk-sharp-3_0
-    webkitgtk
-  ];
-
-  postPatch = ''
-    # Workaround build failure with WebKitGTK 2.40.0
-    # https://github.com/hbons/webkit2-sharp/issues/6
-    substituteInPlace sources/webkit2-sharp-api.raw --replace \
-      '<field cname="parentInstance" access="public" writeable="false" readable="true" name="ParentInstance" type="GtkContainer*"/>' \
-      '<field cname="parent" access="public" writeable="false" readable="true" name="Parent" type="GtkContainer*"/>'
-  '';
-
-  ac_cv_path_MONODOCER = "no";
-  installFlags = [ "GAPIXMLDIR=/tmp/gapixml" ];
-
-  passthru = {
-    inherit webkitgtk;
-  };
-
-  meta = {
-    description = "C# bindings for WebKit 2 with GTK+ 3";
-    homepage = "https://github.com/hbons/webkit2-sharp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kevincox ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6497914c98ef..6156084c5935 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15777,10 +15777,6 @@ with pkgs;
     llvmPackages = llvmPackages_12;
   };
 
-  webkit2-sharp = callPackage ../development/libraries/webkit2-sharp {
-    webkitgtk = webkitgtk_4_0;
-  };
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor =
