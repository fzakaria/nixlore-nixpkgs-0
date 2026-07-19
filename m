From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mopidy: 4.0.3 -> 4.0.5
Date: Sun, 19 Jul 2026 16:56:28 +0000
Message-ID: <543550.patch.97a946249758@nixpkgs.nixlore.dev>
In-Reply-To: <543550@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550/commits/97a9462497584256c1947c3f6d19df0c29f1855a
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the upstream file-library media_dirs containment fix and the
Cyclopts verbose-option fix. Refresh Spotify to 5.0.1, Scrobbler to
3.1.1, ListenBrainz to 0.4.2 and TuneIn to 2.0.0 for Mopidy 4.

Drop the now-upstream Spotify pytest fix. Update TuneIn's build and
runtime dependencies, declare Scrobbler's direct Pykka dependency and
enable both upstream test suites. Document the Mopidy 4 migration and
incompatible extensions in the Nixpkgs release notes.

Changelog:
https://redirect.github.com/mopidy/mopidy/blob/v4.0.5/docs/changelog/index.md#v405-2026-10-16

Assisted-by: pi coding agent / Mika (OpenAI gpt-6.1-sol)
---
 doc/release-notes/rl-2611.section.md          |  5 +++++
 .../audio/mopidy/listenbrainz.nix             |  4 ++--
 pkgs/applications/audio/mopidy/mopidy.nix     |  4 ++--
 pkgs/applications/audio/mopidy/scrobbler.nix  | 11 +++++++----
 pkgs/applications/audio/mopidy/spotify.nix    | 13 ++-----------
 pkgs/applications/audio/mopidy/tunein.nix     | 19 ++++++++++++-------
 6 files changed, 30 insertions(+), 26 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f490853067a1..c106a73a8aa3 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -202,6 +202,11 @@
 
 - `mcphost` has been removed, as it was archived upstream and declared unmaintained.
 
+- `mopidy` has been updated from 3.x to 4.x.
+  Third-party extensions must support Mopidy 4.
+  See the [upstream changelog](https://docs.mopidy.com/stable/changelog/) before upgrading.
+  `mopidyPackages.mopidy-tidal` and `mopidyPackages.mopidy-ytmusic` are marked broken because they are not yet compatible.
+
 - `fflogs` has been removed because it was no longer functional. Users should switch to `archon-lite`.
 
 - `keycloak.plugins.scim-for-keycloak` has been removed. The upstream open-source project is [end-of-life](https://github.com/Captain-P-Goldfish/scim-for-keycloak) and its last release targets Keycloak 20, which is incompatible with the packaged Keycloak.
diff --git a/pkgs/applications/audio/mopidy/listenbrainz.nix b/pkgs/applications/audio/mopidy/listenbrainz.nix
index d0fc0d1722f9..c9388f6c74d5 100644
--- a/pkgs/applications/audio/mopidy/listenbrainz.nix
+++ b/pkgs/applications/audio/mopidy/listenbrainz.nix
@@ -7,14 +7,14 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-listenbrainz";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suaviloquence";
     repo = "mopidy-listenbrainz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e3VrOILOqBvX3j8jEsseFY6ihZiXIm0ela66VRwvlgg=";
+    hash = "sha256-H9pvnvbECFoGTJ5Uy40mrdTqCaCknvT5JKM09u6FWVQ=";
   };
 
   build-system = [
diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
index e0bd55effe35..ccfbc199dd24 100644
--- a/pkgs/applications/audio/mopidy/mopidy.nix
+++ b/pkgs/applications/audio/mopidy/mopidy.nix
@@ -13,14 +13,14 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy";
-  version = "4.0.3";
+  version = "4.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mopidy";
     repo = "mopidy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EmifQxL6HVZrBU1FXR8eMidllhK7Lt+pvfT0DrSP59U=";
+    hash = "sha256-2lRdnrAV2WUvC0vQbuWqm3KiI6cm2LKyYi+475YHquM=";
   };
 
   nativeBuildInputs = [ wrapGAppsNoGuiHook ];
diff --git a/pkgs/applications/audio/mopidy/scrobbler.nix b/pkgs/applications/audio/mopidy/scrobbler.nix
index e96ae8d81325..580d87143e48 100644
--- a/pkgs/applications/audio/mopidy/scrobbler.nix
+++ b/pkgs/applications/audio/mopidy/scrobbler.nix
@@ -7,13 +7,13 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-scrobbler";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "mopidy_scrobbler";
-    hash = "sha256-kYBah5eUZGwFTPlyN+ILjKcZVpW4e1+VFSu2OSlN9Sw=";
+    hash = "sha256-A69tIDeEYn6FztOtBnDkX/CksHorpR2guNEFwbhFt48=";
   };
 
   build-system = [
@@ -23,11 +23,14 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   dependencies = [
     mopidy
+    pythonPackages.pykka
     pythonPackages.pylast
   ];
 
-  # no tests implemented
-  doCheck = false;
+  nativeCheckInputs = [
+    pythonPackages.pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "mopidy_scrobbler" ];
 
   meta = {
diff --git a/pkgs/applications/audio/mopidy/spotify.nix b/pkgs/applications/audio/mopidy/spotify.nix
index aa5a963e1373..9218749a69d8 100644
--- a/pkgs/applications/audio/mopidy/spotify.nix
+++ b/pkgs/applications/audio/mopidy/spotify.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   pythonPackages,
   mopidy,
   nix-update-script,
@@ -9,24 +8,16 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-spotify";
-  version = "5.0.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mopidy";
     repo = "mopidy-spotify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0h1BkC3cY1klxVQ+QsyhY/ZJgbb+LlnDuQRYQbqpHJQ=";
+    hash = "sha256-lrbQFEEEv7vw2dvx26DDEh9k/VUomcpCAYeS85uRKY8=";
   };
 
-  patches = [
-    # Fix single-argument parametrization with pytest 9.1.
-    (fetchpatch {
-      url = "https://github.com/mopidy/mopidy-spotify/commit/5fbc4104d78ef15f81ef080c427551f9d4369873.patch";
-      hash = "sha256-JPy9l8uKWUggpfszpwfMiuNN8abnIlno+zOCB4r5s0s=";
-    })
-  ];
-
   build-system = [
     pythonPackages.setuptools
     pythonPackages.setuptools-scm
diff --git a/pkgs/applications/audio/mopidy/tunein.nix b/pkgs/applications/audio/mopidy/tunein.nix
index 73c0fe329dd5..5915700eb6d5 100644
--- a/pkgs/applications/audio/mopidy/tunein.nix
+++ b/pkgs/applications/audio/mopidy/tunein.nix
@@ -7,31 +7,36 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-tunein";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Mopidy-TuneIn";
-    sha256 = "01y1asylscr73yqx071imhrzfzlg07wmqqzkdvpgm6r35marc2li";
+    pname = "mopidy_tunein";
+    hash = "sha256-90aDymPH1ZhS8ks2Ya+jEwP9vcGvXRFVKfxAA+T9R6M=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
     mopidy
-    pythonPackages.requests
-    # Provides pkg_resources; remove when upstream replaces it.
-    pythonPackages.setuptools_80
+    pythonPackages.httpx
+    pythonPackages.pykka
+  ];
+
+  nativeCheckInputs = [
+    pythonPackages.pytestCheckHook
+    pythonPackages.pytest-httpx
   ];
 
   pythonImportsCheck = [ "mopidy_tunein.tunein" ];
 
   meta = {
     description = "Mopidy extension for playing music from tunein";
-    homepage = "https://github.com/kingosticks/mopidy-tunein";
+    homepage = "https://github.com/mopidy/mopidy-tunein";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
