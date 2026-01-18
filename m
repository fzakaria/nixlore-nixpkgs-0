From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Sun, 18 Jan 2026 17:34:23 +0000
Message-ID: <481370.patch.d1512b7942f8@nixpkgs.nixlore.dev>
In-Reply-To: <481370@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370/commits/d1512b7942f88fe8f7966cbc40fa497a37625076
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Version bump: 1.3.5 → 1.3.6
- Migrate build-system from poetry-core to uv-build (upstream switched
  to the uv_build backend); relax the build backend version bound since
  nixpkgs ships uv-build 0.10.0
- Drop the namespace-package patch: 1.3.6 ships a proper PEP 420
  namespace package (no beetsplug/__init__.py), so other beets plugins
  are no longer shadowed without patching
- Move reflink/toml/typeguard out of runtime dependencies (they are
  dev/test only upstream) and add pytest-xdist to the test inputs
---
 .../python-modules/beets-filetote/default.nix | 35 +++++++------------
 1 file changed, 12 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index e64240fd22c1..ef342d17de57 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -1,20 +1,21 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   buildPythonPackage,
 
   # build-system
-  poetry-core,
+  uv-build,
 
   # nativeBuildInputs
   beets-minimal,
 
+  # dependencies
+  mediafile,
+
   # tests
   pytestCheckHook,
   beets-audible,
-  mediafile,
-  pytest,
+  pytest-xdist,
   reflink,
   toml,
   typeguard,
@@ -23,31 +24,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets-filetote";
-  version = "1.3.5";
+  version = "1.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gtronset";
     repo = "beets-filetote";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qMHjcBrXkVG7U5a1E0yRwNgmg7XinRnK3gnV7jAZLTk=";
+    hash = "sha256-ZrF9Z3Eaem8ZzNJgQoW45MvsNOCoLsd7l/yLQ2pldR0=";
   };
-  # needed to keep beetsplug a namespace package, othwise other plugins will not be found
-  # can be removed with next version
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/gtronset/beets-filetote/commit/762cf0c4b60b8f6b38cf39b027de4241f12cef37.patch?full_index=1";
-      hash = "sha256-c7qIECcqwoV4ZOaA/8JYsM6Aym34peWPh7ZLWUxIYSI=";
-      excludes = [ "CHANGELOG.md" ];
-    })
-  ];
 
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "poetry-core<2.0.0" "poetry-core"
+    # nixpkgs ships uv-build 0.10.0; relax the upstream build backend bound.
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.21,<0.12" "uv_build"
   '';
 
   build-system = [
-    poetry-core
+    uv-build
   ];
 
   nativeBuildInputs = [
@@ -56,15 +50,12 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     mediafile
-    reflink
-    toml
-    typeguard
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     beets-audible
-    mediafile
+    pytest-xdist
     reflink
     toml
     typeguard
@@ -72,8 +63,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pytestFlags = [
-    # This is the same as:
-    #   -r fEs
     "-rfEs"
   ];
 
