From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] renode-bin: 1.16.1 -> 1.17.0
Date: Wed, 23 Sep 2026 19:55:00 +0000
Message-ID: <566303.patch.18b983c4400f@nixpkgs.nixlore.dev>
In-Reply-To: <566303@nixpkgs.nixlore.dev>
References: <566303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566303/commits/18b983c4400f8c469830dcf37f5b06a912484a85
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/renode/renode/releases/tag/v1.17.0

Upstream dropped mono in 1.17 and the former `linux-dotnet` tarball is now
published as `renode-<version>.linux.tar.gz` (same layout, framework-dependent
net8.0), so switch the source URL. This also fixes nix-update, which 404'd on
the old asset name.

New native bits in the tarball:
- bin/platform-lib/linux-x64/librenode.so needs libgcc_s.
- bin/platform-lib/linux-x64/renode-ui (Neutralinojs UI, used by
  `renode --ui`) links against gtk3/cairo/gdk-pixbuf/glib/libpng/X11 and
  dlopen()s libwebkit2gtk-4.1 and, optionally, libayatana-appindicator3,
  so add those as buildInputs/runtimeDependencies. Its resources are
  embedded in an ELF note which `strip` corrupts, so exclude it from
  stripping.

python3Packages is now Python 3.14, where typing.Union is types.UnionType,
which broke the installCheck of the robotframework 6.1 override (pinned by
tests/requirements.txt). Add a patch for robot.utils.type_name and switch the
override to overridePythonAttrs with a proper version.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/renode-bin/package.nix        | 49 +++++++++++++++++--
 .../robotframework-python3.14-type-name.patch | 12 +++++
 2 files changed, 56 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch

diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
index d8314e908541..8092dcd89025 100644
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ b/pkgs/by-name/re/renode-bin/package.nix
@@ -11,8 +11,18 @@
   python3Packages,
   dotnetCorePackages,
   gtk-sharp-3_0,
+  gtk3,
   gtk3-x11,
   dconf,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  libpng,
+  libx11,
+  libxcb,
+  libxrandr,
+  webkitgtk_4_1,
+  libayatana-appindicator,
 }:
 
 let
@@ -31,11 +41,13 @@ let
       # from tools/execution_tracer/requirements.txt
       pyelftools
 
-      (robotframework.overrideDerivation (oldAttrs: {
+      # tests/requirements.txt pins robotframework==6.1
+      (robotframework.overridePythonAttrs (oldAttrs: rec {
+        version = "6.1";
         src = fetchFromGitHub {
           owner = "robotframework";
           repo = "robotframework";
-          rev = "v6.1";
+          tag = "v${version}";
           hash = "sha256-l1VupBKi52UWqJMisT2CVnXph3fGxB63mBVvYdM1NWE=";
         };
         patches = (oldAttrs.patches or [ ]) ++ [
@@ -45,17 +57,19 @@ let
             url = "https://github.com/robotframework/robotframework/commit/921e352556dc8538b72de1e693e2a244d420a26d.patch";
             hash = "sha256-aSaror26x4kVkLVetPEbrJG4H1zstHsNWqmwqOys3zo=";
           })
+          # typing.Union is types.UnionType since Python 3.14
+          ./robotframework-python3.14-type-name.patch
         ];
       }))
     ];
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renode";
-  version = "1.16.1";
+  version = "1.17.0";
 
   src = fetchurl {
-    url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
-    hash = "sha256-YmKcqjMe1L1Ot6vhPuLkg0+8qnDeSS2zll+vpO3FaU8=";
+    url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}.linux.tar.gz";
+    hash = "sha256-1kz/3kjnIGS6nof/NOGGy3qo2PKW3sm7vNaot2rn/XY=";
   };
 
   nativeBuildInputs = [
@@ -63,6 +77,31 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  buildInputs = [
+    # bin/platform-lib/linux-x64/librenode.so
+    (lib.getLib stdenv.cc.cc)
+
+    # bin/platform-lib/linux-x64/renode-ui
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    libpng
+    libx11
+    libxcb
+    libxrandr
+  ];
+
+  # renode-ui dlopen()s these at runtime
+  runtimeDependencies = [
+    webkitgtk_4_1
+    libayatana-appindicator
+  ];
+
+  # renode-ui is a Neutralinojs app with its resources embedded in an ELF note;
+  # stripping it corrupts the binary and it can no longer load them
+  stripExclude = [ "renode-ui" ];
+
   propagatedBuildInputs = [
     gtk-sharp-3_0
   ];
diff --git a/pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch b/pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch
new file mode 100644
index 000000000000..70399d8333f2
--- /dev/null
+++ b/pkgs/by-name/re/renode-bin/robotframework-python3.14-type-name.patch
@@ -0,0 +1,12 @@
+--- a/src/robot/utils/robottypes.py
++++ b/src/robot/utils/robottypes.py
+@@ -84,6 +84,9 @@
+ 
+     For example, 'integer' instead of 'int' and 'file' instead of 'TextIOWrapper'.
+     """
++    # With Python 3.14+ `Union` is `types.UnionType` and it has no `_name`.
++    if item is Union or is_union(item):
++        return 'Union'
+     if getattr(item, '__origin__', None):
+         item = item.__origin__
+     if hasattr(item, '_name') and item._name:
