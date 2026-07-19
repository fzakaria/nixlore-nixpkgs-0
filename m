From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mopidy: 3.4.2 -> 4.0.3
Date: Sun, 19 Jul 2026 16:56:27 +0000
Message-ID: <543550.patch.2dba78cf06c7@nixpkgs.nixlore.dev>
In-Reply-To: <543550@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550/commits/2dba78cf06c7d6dab8c62e8df345312e4eb99cf6
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the compatible extension set for Mopidy 4 and mark Tidal and
YTMusic broken until compatible releases are available. Add direct
dependencies that Mopidy 4 no longer provides transitively.

Use Mopidy 4.0.3 with its GStreamer scanner and standard XDG fallback
fixes. Carry the targeted pytest 9.1 fix. Enable the Mopidy and
Mopidy-MPD upstream test suites. Refresh Mopidy-Local to 4.0.1 and
Mopidy-MPD to 4.0.1.

Changelogs:
https://redirect.github.com/mopidy/mopidy/blob/v4.0.3/docs/changelog/index.md#v403-2026-09-06
https://redirect.github.com/mopidy/mopidy-local/releases/tag/v4.0.1
https://redirect.github.com/mopidy/mopidy-mpd/releases/tag/v4.0.1

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/applications/audio/mopidy/jellyfin.nix   |  1 +
 .../audio/mopidy/listenbrainz.nix             | 11 +++++--
 pkgs/applications/audio/mopidy/local.nix      |  5 +--
 pkgs/applications/audio/mopidy/mopidy.nix     | 32 +++++++++++++------
 pkgs/applications/audio/mopidy/mpd.nix        | 17 ++++++----
 pkgs/applications/audio/mopidy/mpris.nix      |  7 ++--
 pkgs/applications/audio/mopidy/muse.nix       |  2 ++
 pkgs/applications/audio/mopidy/notify.nix     |  8 +++++
 pkgs/applications/audio/mopidy/podcast.nix    |  7 ++--
 pkgs/applications/audio/mopidy/scrobbler.nix  |  7 ++--
 pkgs/applications/audio/mopidy/somafm.nix     |  7 ++--
 pkgs/applications/audio/mopidy/soundcloud.nix |  6 ++--
 pkgs/applications/audio/mopidy/spotify.nix    | 18 +++++++++--
 pkgs/applications/audio/mopidy/subidy.nix     |  2 ++
 pkgs/applications/audio/mopidy/tidal.nix      |  2 ++
 pkgs/applications/audio/mopidy/tunein.nix     |  3 ++
 pkgs/applications/audio/mopidy/ytmusic.nix    |  2 ++
 17 files changed, 101 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
index 57bfca98893d..f3dcf478a516 100644
--- a/pkgs/applications/audio/mopidy/jellyfin.nix
+++ b/pkgs/applications/audio/mopidy/jellyfin.nix
@@ -20,6 +20,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   dependencies = [
     mopidy
+    pythonPackages.requests
     pythonPackages.unidecode
     pythonPackages.websocket-client
   ];
diff --git a/pkgs/applications/audio/mopidy/listenbrainz.nix b/pkgs/applications/audio/mopidy/listenbrainz.nix
index d5dd58105d69..d0fc0d1722f9 100644
--- a/pkgs/applications/audio/mopidy/listenbrainz.nix
+++ b/pkgs/applications/audio/mopidy/listenbrainz.nix
@@ -7,14 +7,14 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-listenbrainz";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suaviloquence";
     repo = "mopidy-listenbrainz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kYZgG2KQMTxMR8tdwwCKkfexDcxcndXG9LSdlnoN/CY=";
+    hash = "sha256-e3VrOILOqBvX3j8jEsseFY6ihZiXIm0ela66VRwvlgg=";
   };
 
   build-system = [
@@ -24,8 +24,15 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies = [
     mopidy
     pythonPackages.musicbrainzngs
+    pythonPackages.pykka
   ];
 
+  nativeCheckInputs = [
+    pythonPackages.pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mopidy_listenbrainz" ];
+
   meta = {
     homepage = "https://github.com/suaviloquence/mopidy-listenbrainz";
     description = "Mopidy extension for recording played tracks and getting recommendations to Listenbrainz, a libre alternative to Last.fm";
diff --git a/pkgs/applications/audio/mopidy/local.nix b/pkgs/applications/audio/mopidy/local.nix
index a164c93f8dfb..1bd1b71d4001 100644
--- a/pkgs/applications/audio/mopidy/local.nix
+++ b/pkgs/applications/audio/mopidy/local.nix
@@ -7,17 +7,18 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-local";
-  version = "3.3.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "mopidy_local";
-    hash = "sha256-y6btbGk5UiVan178x7d9jq5OTnKMbuliHv0aRxuZK3o=";
+    hash = "sha256-C+zGi81jfzmo6J9izaSJ/rdjVCeQZcNnPR+/agvrVwg=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
index 07c89dad0fce..e0bd55effe35 100644
--- a/pkgs/applications/audio/mopidy/mopidy.nix
+++ b/pkgs/applications/audio/mopidy/mopidy.nix
@@ -13,14 +13,14 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy";
-  version = "3.4.2";
+  version = "4.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mopidy";
     repo = "mopidy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2OFav2HaQq/RphmZxLyL1n3suwzt1Y/d4h33EdbStjk=";
+    hash = "sha256-EmifQxL6HVZrBU1FXR8eMidllhK7Lt+pvfT0DrSP59U=";
   };
 
   nativeBuildInputs = [ wrapGAppsNoGuiHook ];
@@ -42,24 +42,38 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   propagatedBuildInputs = [ gobject-introspection ];
 
-  build-system = [ pythonPackages.setuptools ];
+  build-system = with pythonPackages; [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies =
     with pythonPackages;
     [
+      cyclopts
       gst-python
+      httpx
+      platformdirs
+      pydantic
       pygobject3
       pykka
-      requests
-      # Provides pkg_resources required by Mopidy 3 and affected extensions.
-      # Remove when updating to Mopidy 4.
-      setuptools_80
+      rich
       tornado
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ dbus-python ];
 
-  # There are no tests
-  doCheck = false;
+  nativeCheckInputs = with pythonPackages; [
+    dirty-equals
+    polyfactory
+    pytestCheckHook
+    pytest-httpx
+    pytest-mock
+  ];
+
+  disabledTests = [
+    # GStreamer 1.28 does not report the duration of the WAV fixture.
+    "test_lookup_converts_uri_metadata_to_track"
+  ];
 
   passthru.tests = {
     inherit (nixosTests) mopidy;
diff --git a/pkgs/applications/audio/mopidy/mpd.nix b/pkgs/applications/audio/mopidy/mpd.nix
index 199bc0276ce6..d5eae2f6bb78 100644
--- a/pkgs/applications/audio/mopidy/mpd.nix
+++ b/pkgs/applications/audio/mopidy/mpd.nix
@@ -7,21 +7,26 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-mpd";
-  version = "3.3.0";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Mopidy-MPD";
-    hash = "sha256-CeLMRqj9cwBvQrOx7XHVV8MjDjwOosONVlsN2o+vTVM=";
+    pname = "mopidy_mpd";
+    hash = "sha256-iWMEJHJROeU3YU+ollWieAGQWOIYSI+RFWQb3AGE3Nw=";
   };
 
-  build-system = [ pythonPackages.setuptools ];
+  build-system = [
+    pythonPackages.setuptools
+    pythonPackages.setuptools-scm
+  ];
 
   dependencies = [ mopidy ];
 
-  # no tests implemented
-  doCheck = false;
+  nativeCheckInputs = [
+    pythonPackages.pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "mopidy_mpd" ];
 
   meta = {
diff --git a/pkgs/applications/audio/mopidy/mpris.nix b/pkgs/applications/audio/mopidy/mpris.nix
index cb2d224aec70..1e36c201cebf 100644
--- a/pkgs/applications/audio/mopidy/mpris.nix
+++ b/pkgs/applications/audio/mopidy/mpris.nix
@@ -7,17 +7,18 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-mpris";
-  version = "3.0.3";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Mopidy-MPRIS";
-    hash = "sha256-rHQgNIyludTEL7RDC8dIpyGTMOt1Tazn6i/orKlSP4U=";
+    pname = "mopidy_mpris";
+    hash = "sha256-6cQlXxqno96SMQqlheAY3SkttVpEoVJmPjGndcJ4qQA=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
diff --git a/pkgs/applications/audio/mopidy/muse.nix b/pkgs/applications/audio/mopidy/muse.nix
index c863c698ee09..0a5f9df3bd0f 100644
--- a/pkgs/applications/audio/mopidy/muse.nix
+++ b/pkgs/applications/audio/mopidy/muse.nix
@@ -23,6 +23,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies = [
     mopidy
     pythonPackages.pykka
+    # Provides pkg_resources; remove when upstream replaces it.
+    pythonPackages.setuptools_80
   ];
 
   pythonImportsCheck = [ "mopidy_muse" ];
diff --git a/pkgs/applications/audio/mopidy/notify.nix b/pkgs/applications/audio/mopidy/notify.nix
index a3147bf4651e..1df6ef21fe07 100644
--- a/pkgs/applications/audio/mopidy/notify.nix
+++ b/pkgs/applications/audio/mopidy/notify.nix
@@ -17,6 +17,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     hash = "sha256-oAOJvonDDmtpmzgu8Y+BczuLYpfrVlwASIFOW7rhZ94=";
   };
 
+  # Mopidy 4 exposes CoreListener from mopidy.core instead of mopidy.core.listener.
+  # Remove when upstream supports Mopidy 4.
+  postPatch = ''
+    substituteInPlace mopidy_notify/frontend.py \
+      --replace-fail 'from mopidy.core.listener import CoreListener' 'from mopidy.core import CoreListener'
+  '';
+
   build-system = [
     pythonPackages.setuptools
   ];
@@ -26,6 +33,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies = [
     mopidy
     pythonPackages.pydbus
+    pythonPackages.requests
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/mopidy/podcast.nix b/pkgs/applications/audio/mopidy/podcast.nix
index 26452f95c585..cf2fcef3f18b 100644
--- a/pkgs/applications/audio/mopidy/podcast.nix
+++ b/pkgs/applications/audio/mopidy/podcast.nix
@@ -7,17 +7,18 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-podcast";
-  version = "3.0.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Mopidy-Podcast";
-    hash = "sha256-grNPVEVM2PlpYhBXe6sabFjWVB9+q+apIRjcHUxH52A=";
+    pname = "mopidy_podcast";
+    hash = "sha256-EnFMEhJeVjhrwOApgeU92WzYZGraBFTAntmUsc423+o=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
diff --git a/pkgs/applications/audio/mopidy/scrobbler.nix b/pkgs/applications/audio/mopidy/scrobbler.nix
index 502281c0871d..e96ae8d81325 100644
--- a/pkgs/applications/audio/mopidy/scrobbler.nix
+++ b/pkgs/applications/audio/mopidy/scrobbler.nix
@@ -7,17 +7,18 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-scrobbler";
-  version = "2.0.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Mopidy-Scrobbler";
-    sha256 = "11vxgax4xgkggnq4fr1rh2rcvzspkkimck5p3h4phdj3qpnj0680";
+    pname = "mopidy_scrobbler";
+    hash = "sha256-kYBah5eUZGwFTPlyN+ILjKcZVpW4e1+VFSu2OSlN9Sw=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
diff --git a/pkgs/applications/audio/mopidy/somafm.nix b/pkgs/applications/audio/mopidy/somafm.nix
index 3d41ea8af19f..ae153f851fb1 100644
--- a/pkgs/applications/audio/mopidy/somafm.nix
+++ b/pkgs/applications/audio/mopidy/somafm.nix
@@ -7,17 +7,18 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-somafm";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
-    pname = "Mopidy-SomaFM";
-    sha256 = "DC0emxkoWfjGHih2C8nINBFByf521Xf+3Ks4JRxNPLM=";
+    pname = "mopidy_somafm";
+    hash = "sha256-d7yr3jbZ28Sj5I06i34xvxZtXnynW5f6+Iem5lQ6EZ4=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
diff --git a/pkgs/applications/audio/mopidy/soundcloud.nix b/pkgs/applications/audio/mopidy/soundcloud.nix
index 24fb170ecb4c..a5c34a042c12 100644
--- a/pkgs/applications/audio/mopidy/soundcloud.nix
+++ b/pkgs/applications/audio/mopidy/soundcloud.nix
@@ -7,23 +7,25 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-soundcloud";
-  version = "3.0.2";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mopidy";
     repo = "mopidy-soundcloud";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-1Qqbfw6NZ+2K1w+abMBfWo0RAmIRbNyIErEmalmWJ0s=";
+    sha256 = "sha256-3t04O9jtFe4VNl9im1sC/FY4/tTD+yQIfd+vh02VD3E=";
   };
 
   build-system = [
     pythonPackages.setuptools
+    pythonPackages.setuptools-scm
   ];
 
   dependencies = [
     mopidy
     pythonPackages.beautifulsoup4
+    pythonPackages.requests
   ];
 
   doCheck = false;
diff --git a/pkgs/applications/audio/mopidy/spotify.nix b/pkgs/applications/audio/mopidy/spotify.nix
index 7b2271588372..aa5a963e1373 100644
--- a/pkgs/applications/audio/mopidy/spotify.nix
+++ b/pkgs/applications/audio/mopidy/spotify.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   pythonPackages,
   mopidy,
   nix-update-script,
@@ -8,17 +9,28 @@
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "mopidy-spotify";
-  version = "5.0.0a3";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mopidy";
     repo = "mopidy-spotify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pM+kqeWYiPXv9DZDBTgwiEwC6Sbqv6uz5vJ5odcixOw=";
+    hash = "sha256-0h1BkC3cY1klxVQ+QsyhY/ZJgbb+LlnDuQRYQbqpHJQ=";
   };
 
-  build-system = [ pythonPackages.setuptools ];
+  patches = [
+    # Fix single-argument parametrization with pytest 9.1.
+    (fetchpatch {
+      url = "https://github.com/mopidy/mopidy-spotify/commit/5fbc4104d78ef15f81ef080c427551f9d4369873.patch";
+      hash = "sha256-JPy9l8uKWUggpfszpwfMiuNN8abnIlno+zOCB4r5s0s=";
+    })
+  ];
+
+  build-system = [
+    pythonPackages.setuptools
+    pythonPackages.setuptools-scm
+  ];
 
   dependencies = [
     mopidy
diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
index 0a196a3e97f2..83b6531d44ad 100644
--- a/pkgs/applications/audio/mopidy/subidy.nix
+++ b/pkgs/applications/audio/mopidy/subidy.nix
@@ -24,6 +24,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   dependencies = [
     mopidy
     pythonPackages.py-sonic
+    # Provides pkg_resources; remove when upstream replaces it.
+    pythonPackages.setuptools_80
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/applications/audio/mopidy/tidal.nix b/pkgs/applications/audio/mopidy/tidal.nix
index 7d52906b9b5f..d472e9df86f9 100644
--- a/pkgs/applications/audio/mopidy/tidal.nix
+++ b/pkgs/applications/audio/mopidy/tidal.nix
@@ -32,6 +32,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   enabledTestPaths = [ "tests/" ];
 
   meta = {
+    # The extension does not support Mopidy 4's Pydantic-based models yet.
+    broken = true;
     description = "Mopidy extension for playing music from Tidal";
     homepage = "https://github.com/EbbLabs/mopidy-tidal";
     changelog = "https://github.com/EbbLabs/mopidy-tidal/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/applications/audio/mopidy/tunein.nix b/pkgs/applications/audio/mopidy/tunein.nix
index e407be232783..73c0fe329dd5 100644
--- a/pkgs/applications/audio/mopidy/tunein.nix
+++ b/pkgs/applications/audio/mopidy/tunein.nix
@@ -22,6 +22,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   dependencies = [
     mopidy
+    pythonPackages.requests
+    # Provides pkg_resources; remove when upstream replaces it.
+    pythonPackages.setuptools_80
   ];
 
   pythonImportsCheck = [ "mopidy_tunein.tunein" ];
diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index 09727e66856f..b8066c988a4c 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -41,6 +41,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   doCheck = false;
 
   meta = {
+    # No Mopidy 4-compatible release yet; see upstream PR #8.
+    broken = true;
     changelog = "https://github.com/jmcdo29/mopidy-ytmusic/releases/tag/${finalAttrs.src.rev}";
     description = "Mopidy extension for playing music from YouTube Music";
     homepage = "https://github.com/jmcdo29/mopidy-ytmusic";
