From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dmgbuild: 1.6.7 -> 2.0.0
Date: Wed, 25 Nov 2026 07:14:51 +0000
Message-ID: <592869.patch.67bd9be05026@nixpkgs.nixlore.dev>
In-Reply-To: <592869@nixpkgs.nixlore.dev>
References: <592869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592869/commits/67bd9be0502639f4d2149cc882eec54aeeff2c53
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md              |  4 ++++
 .../python-modules/dmgbuild/default.nix           | 15 +++++++--------
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e98f6d49afe7..a8dc2aa2a676 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -26,6 +26,10 @@
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
+- `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
+  The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
+  See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/development/python-modules/dmgbuild/default.nix b/pkgs/development/python-modules/dmgbuild/default.nix
index 899bd5992a02..e718b0566a5b 100644
--- a/pkgs/development/python-modules/dmgbuild/default.nix
+++ b/pkgs/development/python-modules/dmgbuild/default.nix
@@ -3,36 +3,36 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  setuptools-scm,
   ds-store,
-  importlib-resources,
   mac-alias,
 }:
 
 buildPythonPackage rec {
   pname = "dmgbuild";
-  version = "1.6.7";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmgbuild";
     repo = "dmgbuild";
     tag = "v${version}";
-    hash = "sha256-dJHUpMPsYTgJdR3FoIzrH6C/VLWXlktW3o8VXeHxey8=";
+    hash = "sha256-m73IUB9d5HWtj/EnzKrX15tnjFqgeO4cFmvaBvCuR5w=";
   };
 
   postPatch = ''
-    # relax all deps
     substituteInPlace pyproject.toml \
-      --replace-fail "==" ">="
+      --replace-fail "setuptools==84.0.0" "setuptools" \
+      --replace-fail "setuptools_scm==10.3.4" "setuptools_scm"
   '';
 
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   dependencies = [
     ds-store
-    importlib-resources
     mac-alias
   ];
 
@@ -40,8 +40,7 @@ buildPythonPackage rec {
     "dmgbuild"
   ];
 
-  # require permissions to access TextEditor.app
-  # https://github.com/dmgbuild/dmgbuild/blob/refs/tags/v1.6.2/tests/examples/settings.py#L17
+  # tests invoke /usr/sbin/diskutil which requires macOS system services unavailable in the sandbox
   doCheck = false;
 
   meta = {
