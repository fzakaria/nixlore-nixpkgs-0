From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mozjpeg-lossless-optimization: rename from snake case
Date: Fri, 18 Jul 2025 13:59:26 +0000
Message-ID: <426394.patch.6b4d6c2e29cc@nixpkgs.nixlore.dev>
In-Reply-To: <426394@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394/commits/6b4d6c2e29cc755190e5d85b44f6f8d89b00e1c1
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix               |  2 +-
 .../mozjpeg-lossless-optimization/default.nix | 53 +++++++++++++++++++
 .../mozjpeg_lossless_optimization/default.nix | 53 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 57 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
 delete mode 100644 pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 6d6e38a787b0..feb5b5105b02 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python-slugify
     raven
     requests
-    mozjpeg_lossless_optimization
+    mozjpeg-lossless-optimization
     natsort
     distro
     numpy
diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
new file mode 100644
index 000000000000..ce773acd107d
--- /dev/null
+++ b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  buildPythonPackage,
+  mozjpeg,
+  pytestCheckHook,
+  setuptools,
+  cmake,
+  nix-update-script,
+  cffi,
+}:
+buildPythonPackage rec {
+  pname = "mozjpeg-lossless-optimization";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wanadev";
+    repo = "mozjpeg-lossless-optimization";
+    # https://github.com/NixOS/nixpkgs/issues/26302
+    tag = "v${version}";
+    hash = "sha256-0w0e7QbYi3W6MahY8fnI+dYkQHqheOXQn3mJN/UfHlk=";
+    fetchSubmodules = true;
+  };
+
+  # This package needs cmake, but it is not the default builder
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [ mozjpeg ];
+  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [ cffi ];
+
+  # https://github.com/NixOS/nixpkgs/issues/255262
+  preCheck = ''
+    rm -r mozjpeg_lossless_optimization
+  '';
+
+  build-system = [ setuptools ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Python library to optimize JPEGs losslessly using MozJPEG";
+    homepage = "https://github.com/wanadev/mozjpeg-lossless-optimization";
+    changelog = "https://github.com/wanadev/mozjpeg-lossless-optimization/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.adfaure ];
+  };
+}
diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
deleted file mode 100644
index e635d760c203..000000000000
--- a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  buildPythonPackage,
-  mozjpeg,
-  pytestCheckHook,
-  setuptools,
-  cmake,
-  nix-update-script,
-  cffi,
-}:
-buildPythonPackage rec {
-  pname = "mozjpeg_lossless_optimization";
-  version = "1.3.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "wanadev";
-    repo = "mozjpeg-lossless-optimization";
-    # https://github.com/NixOS/nixpkgs/issues/26302
-    tag = "v${version}";
-    hash = "sha256-0w0e7QbYi3W6MahY8fnI+dYkQHqheOXQn3mJN/UfHlk=";
-    fetchSubmodules = true;
-  };
-
-  # This package needs cmake, but it is not the default builder
-  dontUseCmakeConfigure = true;
-
-  buildInputs = [ mozjpeg ];
-  nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ cffi ];
-
-  # https://github.com/NixOS/nixpkgs/issues/255262
-  preCheck = ''
-    rm -r mozjpeg_lossless_optimization
-  '';
-
-  build-system = [ setuptools ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Python library to optimize JPEGs losslessly using MozJPEG";
-    homepage = "https://github.com/wanadev/mozjpeg-lossless-optimization";
-    changelog = "https://github.com/wanadev/mozjpeg-lossless-optimization/releases/tag/${src.tag}";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.adfaure ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b5b75aed9ef5..b81fdb39218b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -435,6 +435,7 @@ mapAliases {
   monkeytype = throw "'monkeytype' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   more-properties = throw "'more-properties' has been removed to due lack of upstream maintenance"; # Added 2026-07-14
   moretools = throw "'moretools' has been removed because it is unmaintained"; # Added 2026-01-19
+  mozjpeg_lossless_optimization = mozjpeg-lossless-optimization; # Added 2026-10-19
   mpd2 = warnAlias "'mpd2' has been renamed to 'python-mpd2'" python-mpd2; # Added 2026-06-14
   mpire = throw "'mpire' has been removed because it is unused in Nixpkgs"; # Added 2026-06-22
   msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caef2cbfdbd..e35e8cec2766 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11306,8 +11306,8 @@ self: super: with self; {
 
   mozilla-django-oidc = callPackage ../development/python-modules/mozilla-django-oidc { };
 
-  mozjpeg_lossless_optimization =
-    callPackage ../development/python-modules/mozjpeg_lossless_optimization
+  mozjpeg-lossless-optimization =
+    callPackage ../development/python-modules/mozjpeg-lossless-optimization
       { };
 
   mpegdash = callPackage ../development/python-modules/mpegdash { };
