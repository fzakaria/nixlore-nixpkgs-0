From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupatch: move to by-name/
Date: Mon, 13 Jul 2026 01:43:36 +0000
Message-ID: <541277.patch.66bab6662e8d@nixpkgs.nixlore.dev>
In-Reply-To: <541277@nixpkgs.nixlore.dev>
References: <541277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541277/commits/66bab6662e8d2bef15626012da9ec8ce3d5b7728
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupatch/package.nix | 49 ++++++++++++++++++++++++++++
 pkgs/tools/text/gnupatch/default.nix | 49 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnupatch/package.nix
 delete mode 100644 pkgs/tools/text/gnupatch/default.nix

diff --git a/pkgs/by-name/gn/gnupatch/package.nix b/pkgs/by-name/gn/gnupatch/package.nix
new file mode 100644
index 000000000000..e32573c05048
--- /dev/null
+++ b/pkgs/by-name/gn/gnupatch/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ed,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "patch";
+  version = "2.8";
+
+  src = fetchurl {
+    url = "mirror://gnu/patch/patch-${finalAttrs.version}.tar.xz";
+    hash = "sha256-+Hzuae7CtPy/YKOWsDCtaqNBXxkqpffuhMrV4R9/WuM=";
+  };
+
+  # This test is filesystem-dependent - observed failing on ZFS.
+  # It is also just plain flaky: it has been observed failing about 10%
+  # of the time on btrfs and ext4 too.
+  postPatch = ''
+    sed -E -i -e '/bad-filenames/d' tests/Makefile.am
+  '';
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "ac_cv_func_strnlen_working=yes"
+  ];
+
+  doCheck = stdenv.hostPlatform.libc != "musl";
+  nativeCheckInputs = [ ed ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "GNU Patch, a program to apply differences to files";
+    mainProgram = "patch";
+    longDescription = ''
+      GNU Patch takes a patch file containing a difference listing
+      produced by the diff program and applies those differences to one or
+      more original files, producing patched versions.
+    '';
+    homepage = "https://savannah.gnu.org/projects/patch";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
deleted file mode 100644
index e32573c05048..000000000000
--- a/pkgs/tools/text/gnupatch/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ed,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "patch";
-  version = "2.8";
-
-  src = fetchurl {
-    url = "mirror://gnu/patch/patch-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+Hzuae7CtPy/YKOWsDCtaqNBXxkqpffuhMrV4R9/WuM=";
-  };
-
-  # This test is filesystem-dependent - observed failing on ZFS.
-  # It is also just plain flaky: it has been observed failing about 10%
-  # of the time on btrfs and ext4 too.
-  postPatch = ''
-    sed -E -i -e '/bad-filenames/d' tests/Makefile.am
-  '';
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "ac_cv_func_strnlen_working=yes"
-  ];
-
-  doCheck = stdenv.hostPlatform.libc != "musl";
-  nativeCheckInputs = [ ed ];
-
-  strictDeps = true;
-
-  meta = {
-    description = "GNU Patch, a program to apply differences to files";
-    mainProgram = "patch";
-    longDescription = ''
-      GNU Patch takes a patch file containing a difference listing
-      produced by the diff program and applies those differences to one or
-      more original files, producing patched versions.
-    '';
-    homepage = "https://savannah.gnu.org/projects/patch";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ mdaniels5757 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4ccbaaa5d70..1bd3059b3f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2099,8 +2099,6 @@ with pkgs;
 
   gnugrep = callPackage ../tools/text/gnugrep { };
 
-  gnupatch = callPackage ../tools/text/gnupatch { };
-
   gnupg1compat = callPackage ../tools/security/gnupg/1compat.nix { };
   gnupg1 = gnupg1compat; # use config.packageOverrides if you prefer original gnupg1
 
