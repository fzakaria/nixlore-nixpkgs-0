From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bzip3: move to pkgs/by-name
Date: Wed, 20 Aug 2025 19:12:34 +0000
Message-ID: <435363.patch.11138fc80496@nixpkgs.nixlore.dev>
In-Reply-To: <435363@nixpkgs.nixlore.dev>
References: <435363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435363/commits/11138fc8049662d6ccee0919a94957dd7a472cf8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using clangStdenv doesn't seem necessary anymore.
---
 pkgs/by-name/bz/bzip3/package.nix        | 56 ++++++++++++++++++++++++
 pkgs/tools/compression/bzip3/default.nix | 56 ------------------------
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 56 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/bz/bzip3/package.nix
 delete mode 100644 pkgs/tools/compression/bzip3/default.nix

diff --git a/pkgs/by-name/bz/bzip3/package.nix b/pkgs/by-name/bz/bzip3/package.nix
new file mode 100644
index 000000000000..e70cb63a5a95
--- /dev/null
+++ b/pkgs/by-name/bz/bzip3/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bzip3";
+  version = "1.5.3";
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "iczelia";
+    repo = "bzip3";
+    tag = finalAttrs.version;
+    hash = "sha256-SOouMUctxsAJdkt84rJBaCbK23GKmXRH9nVgGdDodsk=";
+  };
+
+  postPatch = ''
+    echo -n "${finalAttrs.version}" > .tarball-version
+    patchShebangs build-aux
+
+    # build-aux/ax_subst_man_date.m4 calls git if the file exists
+    rm .gitignore
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  configureFlags = [
+    "--disable-arch-native"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-link-time-optimization" ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Better and stronger spiritual successor to BZip2";
+    homepage = "https://github.com/iczelia/bzip3";
+    changelog = "https://github.com/iczelia/bzip3/blob/${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    pkgConfigModules = [ "bzip3" ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/compression/bzip3/default.nix b/pkgs/tools/compression/bzip3/default.nix
deleted file mode 100644
index e70cb63a5a95..000000000000
--- a/pkgs/tools/compression/bzip3/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bzip3";
-  version = "1.5.3";
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "iczelia";
-    repo = "bzip3";
-    tag = finalAttrs.version;
-    hash = "sha256-SOouMUctxsAJdkt84rJBaCbK23GKmXRH9nVgGdDodsk=";
-  };
-
-  postPatch = ''
-    echo -n "${finalAttrs.version}" > .tarball-version
-    patchShebangs build-aux
-
-    # build-aux/ax_subst_man_date.m4 calls git if the file exists
-    rm .gitignore
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  configureFlags = [
-    "--disable-arch-native"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-link-time-optimization" ];
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "Better and stronger spiritual successor to BZip2";
-    homepage = "https://github.com/iczelia/bzip3";
-    changelog = "https://github.com/iczelia/bzip3/blob/${finalAttrs.src.tag}/NEWS";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    pkgConfigModules = [ "bzip3" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e53758606ad..bed1dbdbcbeb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2427,10 +2427,6 @@ with pkgs;
 
   bzip2_1_1 = callPackage ../tools/compression/bzip2/1_1.nix { };
 
-  bzip3 = callPackage ../tools/compression/bzip3 {
-    stdenv = clangStdenv;
-  };
-
   davix-copy = davix.override { enableThirdPartyCopy = true; };
 
   cdist = python3Packages.callPackage ../tools/admin/cdist { };
