From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy{,Packages}: move into python Packages
Date: Mon, 08 Dec 2025 11:55:50 +0000
Message-ID: <468955.patch.167abcccba5a@nixpkgs.nixlore.dev>
In-Reply-To: <468955@nixpkgs.nixlore.dev>
References: <468955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468955/commits/167abcccba5a07d32e52b09196e8b8d3f5f2213a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/bandcamp.nix   |  36 -----
 pkgs/applications/audio/mopidy/default.nix    |  59 --------
 pkgs/applications/audio/mopidy/iris.nix       |  41 ------
 pkgs/applications/audio/mopidy/jellyfin.nix   |  37 -----
 .../audio/mopidy/listenbrainz.nix             |  35 -----
 pkgs/applications/audio/mopidy/local.nix      |  40 ------
 pkgs/applications/audio/mopidy/moped.nix      |  39 ------
 pkgs/applications/audio/mopidy/mopidy.nix     |  73 ----------
 pkgs/applications/audio/mopidy/mopify.nix     |  39 ------
 pkgs/applications/audio/mopidy/mpd.nix        |  33 -----
 pkgs/applications/audio/mopidy/mpris.nix      |  38 -----
 pkgs/applications/audio/mopidy/muse.nix       |  39 ------
 .../audio/mopidy/musicbox-webclient.nix       |  37 -----
 pkgs/applications/audio/mopidy/notify.nix     |  42 ------
 pkgs/applications/audio/mopidy/podcast.nix    |  43 ------
 pkgs/applications/audio/mopidy/scrobbler.nix  |  38 -----
 pkgs/applications/audio/mopidy/somafm.nix     |  37 -----
 pkgs/applications/audio/mopidy/soundcloud.nix |  38 -----
 pkgs/applications/audio/mopidy/spotify.nix    |  47 -------
 pkgs/applications/audio/mopidy/subidy.nix     |  41 ------
 pkgs/applications/audio/mopidy/tidal.nix      |  41 ------
 pkgs/applications/audio/mopidy/tunein.nix     |  35 -----
 pkgs/applications/audio/mopidy/youtube.nix    |  72 ----------
 pkgs/applications/audio/mopidy/ytmusic.nix    |  50 -------
 .../mopidy-bandcamp/default.nix               |  38 +++++
 .../python-modules/mopidy-iris/default.nix    |  45 ++++++
 .../mopidy-jellyfin/default.nix               |  40 ++++++
 .../mopidy-listenbrainz/default.nix           |  37 +++++
 .../python-modules/mopidy-local/default.nix   |  43 ++++++
 .../python-modules/mopidy-moped/default.nix   |  40 ++++++
 .../python-modules/mopidy-mopify/default.nix  |  41 ++++++
 .../python-modules/mopidy-mpd/default.nix     |  34 +++++
 .../python-modules/mopidy-mpris/default.nix   |  40 ++++++
 .../python-modules/mopidy-muse/default.nix    |  41 ++++++
 .../mopidy-musicbox-webclient/default.nix     |  38 +++++
 .../python-modules/mopidy-notify/default.nix  |  45 ++++++
 .../python-modules/mopidy-podcast/default.nix |  47 +++++++
 .../mopidy-scrobbler/default.nix              |  40 ++++++
 .../python-modules/mopidy-somafm/default.nix  |  38 +++++
 .../mopidy-soundcloud/default.nix             |  40 ++++++
 .../python-modules/mopidy-spotify/default.nix |  52 +++++++
 .../python-modules/mopidy-subidy/default.nix  |  44 ++++++
 .../python-modules/mopidy-tidal/default.nix   |  45 ++++++
 .../python-modules/mopidy-tunein/default.nix  |  36 +++++
 .../python-modules/mopidy-youtube/default.nix |  81 +++++++++++
 .../python-modules/mopidy-ytmusic/default.nix |  50 +++++++
 .../python-modules/mopidy/default.nix         | 130 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  49 ++++++-
 pkgs/top-level/all-packages.nix               |  32 +----
 pkgs/top-level/python-packages.nix            |  46 +++++++
 50 files changed, 1180 insertions(+), 1062 deletions(-)
 delete mode 100644 pkgs/applications/audio/mopidy/bandcamp.nix
 delete mode 100644 pkgs/applications/audio/mopidy/default.nix
 delete mode 100644 pkgs/applications/audio/mopidy/iris.nix
 delete mode 100644 pkgs/applications/audio/mopidy/jellyfin.nix
 delete mode 100644 pkgs/applications/audio/mopidy/listenbrainz.nix
 delete mode 100644 pkgs/applications/audio/mopidy/local.nix
 delete mode 100644 pkgs/applications/audio/mopidy/moped.nix
 delete mode 100644 pkgs/applications/audio/mopidy/mopidy.nix
 delete mode 100644 pkgs/applications/audio/mopidy/mopify.nix
 delete mode 100644 pkgs/applications/audio/mopidy/mpd.nix
 delete mode 100644 pkgs/applications/audio/mopidy/mpris.nix
 delete mode 100644 pkgs/applications/audio/mopidy/muse.nix
 delete mode 100644 pkgs/applications/audio/mopidy/musicbox-webclient.nix
 delete mode 100644 pkgs/applications/audio/mopidy/notify.nix
 delete mode 100644 pkgs/applications/audio/mopidy/podcast.nix
 delete mode 100644 pkgs/applications/audio/mopidy/scrobbler.nix
 delete mode 100644 pkgs/applications/audio/mopidy/somafm.nix
 delete mode 100644 pkgs/applications/audio/mopidy/soundcloud.nix
 delete mode 100644 pkgs/applications/audio/mopidy/spotify.nix
 delete mode 100644 pkgs/applications/audio/mopidy/subidy.nix
 delete mode 100644 pkgs/applications/audio/mopidy/tidal.nix
 delete mode 100644 pkgs/applications/audio/mopidy/tunein.nix
 delete mode 100644 pkgs/applications/audio/mopidy/youtube.nix
 delete mode 100644 pkgs/applications/audio/mopidy/ytmusic.nix
 create mode 100644 pkgs/development/python-modules/mopidy-bandcamp/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-iris/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-jellyfin/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-listenbrainz/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-local/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-moped/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-mopify/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-mpd/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-mpris/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-muse/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-musicbox-webclient/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-notify/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-podcast/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-scrobbler/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-somafm/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-soundcloud/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-spotify/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-subidy/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-tidal/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-tunein/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-youtube/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy-ytmusic/default.nix
 create mode 100644 pkgs/development/python-modules/mopidy/default.nix

diff --git a/pkgs/applications/audio/mopidy/bandcamp.nix b/pkgs/applications/audio/mopidy/bandcamp.nix
deleted file mode 100644
index c389c1cad22e..000000000000
--- a/pkgs/applications/audio/mopidy/bandcamp.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-bandcamp";
-  version = "1.1.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Bandcamp";
-    hash = "sha256-wg9zcOKfZQRhpyA1Cu5wvdwKpmrlcr2m9mrqBHgUXAQ=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.pykka
-  ];
-
-  pythonImportsCheck = [ "mopidy_bandcamp" ];
-
-  meta = with lib; {
-    description = "Mopidy extension for playing music from bandcamp";
-    homepage = "https://github.com/impliedchaos/mopidy-bandcamp";
-    license = licenses.mit;
-    maintainers = with maintainers; [ desttinghim ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
deleted file mode 100644
index 8ca531e5392c..000000000000
--- a/pkgs/applications/audio/mopidy/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  newScope,
-  python,
-}:
-
-# Create a custom scope so we are consistent in which python version is used
-lib.makeScope newScope (
-  self: with self; {
-    inherit python;
-    pythonPackages = python.pkgs;
-
-    mopidy = callPackage ./mopidy.nix { };
-
-    mopidy-bandcamp = callPackage ./bandcamp.nix { };
-
-    mopidy-listenbrainz = callPackage ./listenbrainz.nix { };
-
-    mopidy-iris = callPackage ./iris.nix { };
-
-    mopidy-jellyfin = callPackage ./jellyfin.nix { };
-
-    mopidy-local = callPackage ./local.nix { };
-
-    mopidy-moped = callPackage ./moped.nix { };
-
-    mopidy-mopify = callPackage ./mopify.nix { };
-
-    mopidy-mpd = callPackage ./mpd.nix { };
-
-    mopidy-mpris = callPackage ./mpris.nix { };
-
-    mopidy-muse = callPackage ./muse.nix { };
-
-    mopidy-musicbox-webclient = callPackage ./musicbox-webclient.nix { };
-
-    mopidy-notify = callPackage ./notify.nix { };
-
-    mopidy-podcast = callPackage ./podcast.nix { };
-
-    mopidy-scrobbler = callPackage ./scrobbler.nix { };
-
-    mopidy-somafm = callPackage ./somafm.nix { };
-
-    mopidy-soundcloud = callPackage ./soundcloud.nix { };
-
-    mopidy-spotify = callPackage ./spotify.nix { };
-
-    mopidy-tidal = callPackage ./tidal.nix { };
-
-    mopidy-tunein = callPackage ./tunein.nix { };
-
-    mopidy-youtube = callPackage ./youtube.nix { };
-
-    mopidy-ytmusic = callPackage ./ytmusic.nix { };
-
-    mopidy-subidy = callPackage ./subidy.nix { };
-  }
-)
diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
deleted file mode 100644
index 7b619f41ae8f..000000000000
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-iris";
-  version = "3.70.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "mopidy_iris";
-    inherit version;
-    hash = "sha256-md/1blTTtjiAAb/jiLE2EfiSlIUwEga8U7OiuKa466k=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.configobj
-    pythonPackages.requests
-    pythonPackages.tornado
-  ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "mopidy_iris" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/jaedb/Iris";
-    description = "Fully-functional Mopidy web client encompassing Spotify and many other backends";
-    license = licenses.asl20;
-    maintainers = [ maintainers.rvolosatovs ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
deleted file mode 100644
index 6c407dd3c02e..000000000000
--- a/pkgs/applications/audio/mopidy/jellyfin.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-jellyfin";
-  version = "1.0.6";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "mopidy_jellyfin";
-    hash = "sha256-IKCPypMuluR0+mMALp8lB1oB1pSw4rN4rOl/eKn+Qvo=";
-  };
-
-  build-system = [ pythonPackages.setuptools ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.unidecode
-    pythonPackages.websocket-client
-  ];
-
-  # no tests implemented
-  doCheck = false;
-  pythonImportsCheck = [ "mopidy_jellyfin" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/jellyfin/mopidy-jellyfin";
-    description = "Mopidy extension for playing audio files from Jellyfin";
-    license = licenses.asl20;
-    maintainers = [ maintainers.pstn ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/listenbrainz.nix b/pkgs/applications/audio/mopidy/listenbrainz.nix
deleted file mode 100644
index cf402f85d2c8..000000000000
--- a/pkgs/applications/audio/mopidy/listenbrainz.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchFromGitHub,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-listenbrainz";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "suaviloquence";
-    repo = "mopidy-listenbrainz";
-    tag = "v${version}";
-    hash = "sha256-kYZgG2KQMTxMR8tdwwCKkfexDcxcndXG9LSdlnoN/CY=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.musicbrainzngs
-  ];
-
-  meta = {
-    homepage = "https://github.com/suaviloquence/mopidy-listenbrainz";
-    description = "Mopidy extension for recording played tracks and getting recommendations to Listenbrainz, a libre alternative to Last.fm";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bohanubis ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/local.nix b/pkgs/applications/audio/mopidy/local.nix
deleted file mode 100644
index ddb91a8c01ab..000000000000
--- a/pkgs/applications/audio/mopidy/local.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  mopidy,
-  pythonPackages,
-  fetchPypi,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-local";
-  version = "3.3.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "mopidy_local";
-    hash = "sha256-y6btbGk5UiVan178x7d9jq5OTnKMbuliHv0aRxuZK3o=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.uritools
-  ];
-
-  nativeCheckInputs = [
-    pythonPackages.pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "mopidy_local" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mopidy/mopidy-local";
-    description = "Mopidy extension for playing music from your local music archive";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ruuda ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/moped.nix b/pkgs/applications/audio/mopidy/moped.nix
deleted file mode 100644
index 21e8c5a1cd58..000000000000
--- a/pkgs/applications/audio/mopidy/moped.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-  glibcLocales,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-moped";
-  version = "0.7.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Moped";
-    sha256 = "15461174037d87af93dd59a236d4275c5abf71cea0670ffff24a7d0399a8a2e4";
-  };
-
-  LC_ALL = "en_US.UTF-8";
-  buildInputs = [ glibcLocales ];
-
-  build-system = [ pythonPackages.setuptools ];
-
-  dependencies = [ mopidy ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "mopidy_moped" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/martijnboland/moped";
-    description = "Web client for Mopidy";
-    license = licenses.mit;
-    maintainers = [ ];
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
deleted file mode 100644
index b0beb5a8a516..000000000000
--- a/pkgs/applications/audio/mopidy/mopidy.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pythonPackages,
-  wrapGAppsNoGuiHook,
-  gst_all_1,
-  glib-networking,
-  gobject-introspection,
-  pipewire,
-  nixosTests,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy";
-  version = "3.4.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mopidy";
-    repo = "mopidy";
-    tag = "v${version}";
-    hash = "sha256-2OFav2HaQq/RphmZxLyL1n3suwzt1Y/d4h33EdbStjk=";
-  };
-
-  nativeBuildInputs = [ wrapGAppsNoGuiHook ];
-
-  buildInputs =
-    with gst_all_1;
-    [
-      glib-networking
-      gst-plugins-bad
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gst-plugins-rs
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pipewire ];
-
-  propagatedNativeBuildInputs = [ gobject-introspection ];
-
-  propagatedBuildInputs = [ gobject-introspection ];
-
-  build-system = [ pythonPackages.setuptools ];
-
-  dependencies =
-    with pythonPackages;
-    [
-      gst-python
-      pygobject3
-      pykka
-      requests
-      setuptools
-      tornado
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ dbus-python ];
-
-  # There are no tests
-  doCheck = false;
-
-  passthru.tests = {
-    inherit (nixosTests) mopidy;
-  };
-
-  meta = {
-    homepage = "https://www.mopidy.com/";
-    description = "Extensible music server that plays music from local disk, Spotify, SoundCloud, and more";
-    mainProgram = "mopidy";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.fpletz ];
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/mopify.nix b/pkgs/applications/audio/mopidy/mopify.nix
deleted file mode 100644
index 5fc4a93ed6b7..000000000000
--- a/pkgs/applications/audio/mopidy/mopify.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-mopify";
-  version = "1.7.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Mopify";
-    hash = "sha256-RlCC+39zC+LeA/QDWPHYx5TrEwOgVrnvcH1Xg12qSLE=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.configobj
-  ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "mopidy_mopify" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/dirkgroenen/mopidy-mopify";
-    description = "Mopidy webclient based on the Spotify webbased interface";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.Gonzih ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/mpd.nix b/pkgs/applications/audio/mopidy/mpd.nix
deleted file mode 100644
index bcdac00f619b..000000000000
--- a/pkgs/applications/audio/mopidy/mpd.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-mpd";
-  version = "3.3.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-MPD";
-    hash = "sha256-CeLMRqj9cwBvQrOx7XHVV8MjDjwOosONVlsN2o+vTVM=";
-  };
-
-  build-system = [ pythonPackages.setuptools ];
-
-  dependencies = [ mopidy ];
-
-  # no tests implemented
-  doCheck = false;
-  pythonImportsCheck = [ "mopidy_mpd" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mopidy/mopidy-mpd";
-    description = "Mopidy extension for controlling playback from MPD clients";
-    license = licenses.asl20;
-    maintainers = [ maintainers.tomahna ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/mpris.nix b/pkgs/applications/audio/mopidy/mpris.nix
deleted file mode 100644
index 259a94fa18a3..000000000000
--- a/pkgs/applications/audio/mopidy/mpris.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-mpris";
-  version = "3.0.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-MPRIS";
-    hash = "sha256-rHQgNIyludTEL7RDC8dIpyGTMOt1Tazn6i/orKlSP4U=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.pydbus
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "mopidy_mpris" ];
-
-  meta = with lib; {
-    homepage = "https://www.mopidy.com/";
-    description = "Mopidy extension for controlling Mopidy through D-Bus using the MPRIS specification";
-    license = licenses.asl20;
-    maintainers = [ maintainers.nickhu ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/muse.nix b/pkgs/applications/audio/mopidy/muse.nix
deleted file mode 100644
index 28bddda5fd51..000000000000
--- a/pkgs/applications/audio/mopidy/muse.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-muse";
-  version = "0.0.33";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Muse";
-    hash = "sha256-CEPAPWtMrD+HljyqBB6EAyGVeOjzkvVoEywlE4XEJGs=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.pykka
-  ];
-
-  pythonImportsCheck = [ "mopidy_muse" ];
-
-  # has no tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Mopidy web client with Snapcast support";
-    homepage = "https://github.com/cristianpb/muse";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/musicbox-webclient.nix b/pkgs/applications/audio/mopidy/musicbox-webclient.nix
deleted file mode 100644
index fa39eace57d0..000000000000
--- a/pkgs/applications/audio/mopidy/musicbox-webclient.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-musicbox-webclient";
-  version = "3.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pimusicbox";
-    repo = "mopidy-musicbox-webclient";
-    tag = "v${version}";
-    sha256 = "1lzarazq67gciyn6r8cdms0f7j0ayyfwhpf28z93ydb280mfrrb9";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Mopidy frontend extension and web client with additional features for Pi MusicBox";
-    homepage = "https://github.com/pimusicbox/mopidy-musicbox-webclient";
-    changelog = "https://github.com/pimusicbox/mopidy-musicbox-webclient/blob/v${version}/CHANGELOG.rst";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/notify.nix b/pkgs/applications/audio/mopidy/notify.nix
deleted file mode 100644
index ea989b951e49..000000000000
--- a/pkgs/applications/audio/mopidy/notify.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  pythonPackages,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-notify";
-  version = "0.2.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Notify";
-    hash = "sha256-8FT4O4k0wEsdHA1vJaOW9UamJ3QLyO47HwL5XcSU3Pc=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  pythonRelaxDeps = [ "pykka" ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.pydbus
-  ];
-
-  nativeBuildInputs = [
-    pythonPackages.pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "mopidy_notify" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/phijor/mopidy-notify";
-    description = "Mopidy extension for showing desktop notifications on track change";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/podcast.nix b/pkgs/applications/audio/mopidy/podcast.nix
deleted file mode 100644
index 493e2a1f4bd2..000000000000
--- a/pkgs/applications/audio/mopidy/podcast.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-podcast";
-  version = "3.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Podcast";
-    hash = "sha256-grNPVEVM2PlpYhBXe6sabFjWVB9+q+apIRjcHUxH52A=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.cachetools
-    pythonPackages.uritools
-  ];
-
-  nativeCheckInputs = [
-    pythonPackages.pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "mopidy_podcast" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/tkem/mopidy-podcast";
-    description = "Mopidy extension for browsing and playing podcasts";
-    license = licenses.asl20;
-    maintainers = [
-      maintainers.daneads
-    ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/scrobbler.nix b/pkgs/applications/audio/mopidy/scrobbler.nix
deleted file mode 100644
index e47f85beb1a4..000000000000
--- a/pkgs/applications/audio/mopidy/scrobbler.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-scrobbler";
-  version = "2.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-Scrobbler";
-    sha256 = "11vxgax4xgkggnq4fr1rh2rcvzspkkimck5p3h4phdj3qpnj0680";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.pylast
-  ];
-
-  # no tests implemented
-  doCheck = false;
-  pythonImportsCheck = [ "mopidy_scrobbler" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mopidy/mopidy-scrobbler";
-    description = "Mopidy extension for scrobbling played tracks to Last.fm";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ jakeisnt ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/somafm.nix b/pkgs/applications/audio/mopidy/somafm.nix
deleted file mode 100644
index cda376c41281..000000000000
--- a/pkgs/applications/audio/mopidy/somafm.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-somafm";
-  version = "2.0.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-SomaFM";
-    sha256 = "DC0emxkoWfjGHih2C8nINBFByf521Xf+3Ks4JRxNPLM=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "mopidy_somafm" ];
-
-  meta = with lib; {
-    homepage = "https://www.mopidy.com/";
-    description = "Mopidy extension for playing music from SomaFM";
-    license = licenses.mit;
-    maintainers = [ maintainers.nickhu ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/soundcloud.nix b/pkgs/applications/audio/mopidy/soundcloud.nix
deleted file mode 100644
index 61dbcc2aa640..000000000000
--- a/pkgs/applications/audio/mopidy/soundcloud.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-soundcloud";
-  version = "3.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mopidy";
-    repo = "mopidy-soundcloud";
-    tag = "v${version}";
-    sha256 = "sha256-1Qqbfw6NZ+2K1w+abMBfWo0RAmIRbNyIErEmalmWJ0s=";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.beautifulsoup4
-  ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "mopidy_soundcloud" ];
-
-  meta = with lib; {
-    description = "Mopidy extension for playing music from SoundCloud";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/spotify.nix b/pkgs/applications/audio/mopidy/spotify.nix
deleted file mode 100644
index c830950dbac9..000000000000
--- a/pkgs/applications/audio/mopidy/spotify.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-  mopidy,
-  nix-update-script,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-spotify";
-  version = "5.0.0a3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mopidy";
-    repo = "mopidy-spotify";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-pM+kqeWYiPXv9DZDBTgwiEwC6Sbqv6uz5vJ5odcixOw=";
-  };
-
-  build-system = [ pythonPackages.setuptools ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.pykka
-    pythonPackages.requests
-  ];
-
-  nativeCheckInputs = [
-    pythonPackages.pytestCheckHook
-    pythonPackages.responses
-  ];
-
-  pythonImportsCheck = [ "mopidy_spotify" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Mopidy extension for playing music from Spotify";
-    homepage = "https://github.com/mopidy/mopidy-spotify";
-    changelog = "https://github.com/mopidy/mopidy-spotify/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ getchoo ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
deleted file mode 100644
index 6050da53fb29..000000000000
--- a/pkgs/applications/audio/mopidy/subidy.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-subidy";
-  version = "1.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Prior99";
-    repo = "mopidy-subidy";
-    tag = version;
-    sha256 = "0c5ghhhrj5v3yp4zmll9ari6r5c6ha8c1izwqshvadn40b02q7xz";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.py-sonic
-  ];
-
-  nativeCheckInputs = [
-    pythonPackages.pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "mopidy_subidy" ];
-
-  meta = with lib; {
-    homepage = "https://www.mopidy.com/";
-    description = "Mopidy extension for playing music from a Subsonic-compatible Music Server";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ wenngle ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/tidal.nix b/pkgs/applications/audio/mopidy/tidal.nix
deleted file mode 100644
index 5bde7e3ff8e7..000000000000
--- a/pkgs/applications/audio/mopidy/tidal.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  mopidy,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "Mopidy-Tidal";
-  version = "0.3.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tehkillerbee";
-    repo = "mopidy-tidal";
-    tag = "v${version}";
-    hash = "sha256-wqx/30UQVm1fEwP/bZeW7TtzGfn/wI0klQnFr9E3AOs=";
-  };
-
-  build-system = [ python3Packages.poetry-core ];
-
-  dependencies = [
-    mopidy
-    python3Packages.tidalapi
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-mock
-  ];
-
-  enabledTestPaths = [ "tests/" ];
-
-  meta = {
-    description = "Mopidy extension for playing music from Tidal";
-    homepage = "https://github.com/tehkillerbee/mopidy-tidal";
-    changelog = "https://github.com/tehkillerbee/mopidy-tidal/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/tunein.nix b/pkgs/applications/audio/mopidy/tunein.nix
deleted file mode 100644
index a356e13e76e6..000000000000
--- a/pkgs/applications/audio/mopidy/tunein.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  mopidy,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-tunein";
-  version = "1.1.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit version;
-    pname = "Mopidy-TuneIn";
-    sha256 = "01y1asylscr73yqx071imhrzfzlg07wmqqzkdvpgm6r35marc2li";
-  };
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-  ];
-
-  pythonImportsCheck = [ "mopidy_tunein.tunein" ];
-
-  meta = with lib; {
-    description = "Mopidy extension for playing music from tunein";
-    homepage = "https://github.com/kingosticks/mopidy-tunein";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/youtube.nix b/pkgs/applications/audio/mopidy/youtube.nix
deleted file mode 100644
index a59a25aabe29..000000000000
--- a/pkgs/applications/audio/mopidy/youtube.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-  mopidy,
-  pkgs,
-  extraPkgs ? pkgs: [ ],
-}:
-
-pythonPackages.buildPythonApplication rec {
-  pname = "mopidy-youtube";
-  version = "3.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "natumbri";
-    repo = "mopidy-youtube";
-    tag = "v${version}";
-    hash = "sha256-iFt7r8Ljymc+grNJiOClTHkZOeo7AcYpcNc8tLMPROk=";
-  };
-
-  postPatch = ''
-    substituteInPlace mopidy_youtube/youtube.py \
-      --replace-fail 'youtube_dl_package = "youtube_dl"' 'youtube_dl_package = "yt_dlp"'
-    substituteInPlace tests/conftest.py \
-      --replace-fail 'import youtube_dl' 'import yt_dlp' \
-      --replace-fail 'patcher = mock.patch.object(youtube, "youtube_dl", spec=youtube_dl)' \
-      'patcher = mock.patch.object(youtube, "youtube_dl", spec=yt_dlp)' \
-      --replace-fail '"youtube_dl_package": "youtube_dl",' '"youtube_dl_package": "yt_dlp",'
-  '';
-
-  build-system = [
-    pythonPackages.setuptools
-  ];
-
-  dependencies = [
-    mopidy
-    pythonPackages.beautifulsoup4
-    pythonPackages.cachetools
-    pythonPackages.pykka
-    pythonPackages.requests
-    pythonPackages.ytmusicapi
-    pythonPackages.yt-dlp
-  ]
-  ++ extraPkgs pkgs; # should we remove this? If we do, don't forget to also change the docs!
-
-  nativeCheckInputs = with pythonPackages; [
-    vcrpy
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Test requires a YouTube API key
-    "test_get_default_config"
-  ];
-
-  disabledTestPaths = [
-    # Disable tests which interact with Youtube
-    "tests/test_api.py"
-    "tests/test_backend.py"
-    "tests/test_youtube.py"
-  ];
-
-  pythonImportsCheck = [ "mopidy_youtube" ];
-
-  meta = with lib; {
-    description = "Mopidy extension for playing music from YouTube";
-    homepage = "https://github.com/natumbri/mopidy-youtube";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
deleted file mode 100644
index 5db613bc3ebe..000000000000
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  mopidy,
-}:
-
-let
-  python = python3;
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "mopidy-ytmusic";
-  version = "0.3.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jmcdo29";
-    repo = "mopidy-ytmusic";
-    rev = "v${version}";
-    hash = "sha256-2o4fDtaIxRDvIiAGV/9qK/00BmYXasBUwW03fxFcDAU=";
-  };
-
-  postPatch = ''
-    # only setup.py has up to date dependencies
-    rm pyproject.toml
-  '';
-
-  nativeBuildInputs = with python.pkgs; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    (mopidy.override { pythonPackages = python.pkgs; })
-    python.pkgs.ytmusicapi
-    python.pkgs.pytube
-  ];
-
-  pythonImportsCheck = [ "mopidy_ytmusic" ];
-
-  # has no tests
-  doCheck = false;
-
-  meta = with lib; {
-    changelog = "https://github.com/jmcdo29/mopidy-ytmusic/releases/tag/${src.rev}";
-    description = "Mopidy extension for playing music from YouTube Music";
-    homepage = "https://github.com/jmcdo29/mopidy-ytmusic";
-    license = licenses.asl20;
-    maintainers = [ maintainers.nickhu ];
-  };
-}
diff --git a/pkgs/development/python-modules/mopidy-bandcamp/default.nix b/pkgs/development/python-modules/mopidy-bandcamp/default.nix
new file mode 100644
index 000000000000..d7bf9ca6e8fa
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-bandcamp/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  pykka,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-bandcamp";
+  version = "1.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Bandcamp";
+    hash = "sha256-wg9zcOKfZQRhpyA1Cu5wvdwKpmrlcr2m9mrqBHgUXAQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    pykka
+  ];
+
+  pythonImportsCheck = [ "mopidy_bandcamp" ];
+
+  meta = with lib; {
+    description = "Mopidy extension for playing music from bandcamp";
+    homepage = "https://github.com/impliedchaos/mopidy-bandcamp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ desttinghim ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-iris/default.nix b/pkgs/development/python-modules/mopidy-iris/default.nix
new file mode 100644
index 000000000000..aa93b3bde391
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-iris/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  configobj,
+  requests,
+  tornado,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-iris";
+  version = "3.70.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "mopidy_iris";
+    inherit version;
+    hash = "sha256-md/1blTTtjiAAb/jiLE2EfiSlIUwEga8U7OiuKa466k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    configobj
+    requests
+    tornado
+  ];
+
+  # no tests implemented
+  doCheck = false;
+
+  pythonImportsCheck = [ "mopidy_iris" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/jaedb/Iris";
+    description = "Fully-functional Mopidy web client encompassing Spotify and many other backends";
+    license = licenses.asl20;
+    maintainers = [ maintainers.rvolosatovs ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-jellyfin/default.nix b/pkgs/development/python-modules/mopidy-jellyfin/default.nix
new file mode 100644
index 000000000000..eb9715c3cde2
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-jellyfin/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  unidecode,
+  websocket-client,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-jellyfin";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "mopidy_jellyfin";
+    hash = "sha256-IKCPypMuluR0+mMALp8lB1oB1pSw4rN4rOl/eKn+Qvo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    mopidy
+    unidecode
+    websocket-client
+  ];
+
+  # no tests implemented
+  doCheck = false;
+  pythonImportsCheck = [ "mopidy_jellyfin" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/jellyfin/mopidy-jellyfin";
+    description = "Mopidy extension for playing audio files from Jellyfin";
+    license = licenses.asl20;
+    maintainers = [ maintainers.pstn ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-listenbrainz/default.nix b/pkgs/development/python-modules/mopidy-listenbrainz/default.nix
new file mode 100644
index 000000000000..1fc41e620ea3
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-listenbrainz/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mopidy,
+  setuptools,
+  musicbrainzngs,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-listenbrainz";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "suaviloquence";
+    repo = "mopidy-listenbrainz";
+    tag = "v${version}";
+    hash = "sha256-kYZgG2KQMTxMR8tdwwCKkfexDcxcndXG9LSdlnoN/CY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    musicbrainzngs
+  ];
+
+  meta = {
+    homepage = "https://github.com/suaviloquence/mopidy-listenbrainz";
+    description = "Mopidy extension for recording played tracks and getting recommendations to Listenbrainz, a libre alternative to Last.fm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bohanubis ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-local/default.nix b/pkgs/development/python-modules/mopidy-local/default.nix
new file mode 100644
index 000000000000..76b855810eb7
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-local/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  mopidy,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  uritools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-local";
+  version = "3.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "mopidy_local";
+    hash = "sha256-y6btbGk5UiVan178x7d9jq5OTnKMbuliHv0aRxuZK3o=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    uritools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mopidy_local" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mopidy/mopidy-local";
+    description = "Mopidy extension for playing music from your local music archive";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ruuda ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-moped/default.nix b/pkgs/development/python-modules/mopidy-moped/default.nix
new file mode 100644
index 000000000000..9c315bb61610
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-moped/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  glibcLocales,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-moped";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Moped";
+    sha256 = "15461174037d87af93dd59a236d4275c5abf71cea0670ffff24a7d0399a8a2e4";
+  };
+
+  LC_ALL = "en_US.UTF-8";
+  buildInputs = [ glibcLocales ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ mopidy ];
+
+  # no tests implemented
+  doCheck = false;
+
+  pythonImportsCheck = [ "mopidy_moped" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/martijnboland/moped";
+    description = "Web client for Mopidy";
+    license = licenses.mit;
+    maintainers = [ ];
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-mopify/default.nix b/pkgs/development/python-modules/mopidy-mopify/default.nix
new file mode 100644
index 000000000000..c61df7f6f75f
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-mopify/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  configobj,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-mopify";
+  version = "1.7.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Mopify";
+    hash = "sha256-RlCC+39zC+LeA/QDWPHYx5TrEwOgVrnvcH1Xg12qSLE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    configobj
+  ];
+
+  # no tests implemented
+  doCheck = false;
+
+  pythonImportsCheck = [ "mopidy_mopify" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/dirkgroenen/mopidy-mopify";
+    description = "Mopidy webclient based on the Spotify webbased interface";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.Gonzih ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-mpd/default.nix b/pkgs/development/python-modules/mopidy-mpd/default.nix
new file mode 100644
index 000000000000..439b572a7a28
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-mpd/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-mpd";
+  version = "3.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-MPD";
+    hash = "sha256-CeLMRqj9cwBvQrOx7XHVV8MjDjwOosONVlsN2o+vTVM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ mopidy ];
+
+  # no tests implemented
+  doCheck = false;
+  pythonImportsCheck = [ "mopidy_mpd" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mopidy/mopidy-mpd";
+    description = "Mopidy extension for controlling playback from MPD clients";
+    license = licenses.asl20;
+    maintainers = [ maintainers.tomahna ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-mpris/default.nix b/pkgs/development/python-modules/mopidy-mpris/default.nix
new file mode 100644
index 000000000000..27941f7baa59
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-mpris/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  pydbus,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-mpris";
+  version = "3.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-MPRIS";
+    hash = "sha256-rHQgNIyludTEL7RDC8dIpyGTMOt1Tazn6i/orKlSP4U=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    pydbus
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "mopidy_mpris" ];
+
+  meta = with lib; {
+    homepage = "https://www.mopidy.com/";
+    description = "Mopidy extension for controlling Mopidy through D-Bus using the MPRIS specification";
+    license = licenses.asl20;
+    maintainers = [ maintainers.nickhu ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-muse/default.nix b/pkgs/development/python-modules/mopidy-muse/default.nix
new file mode 100644
index 000000000000..e5782f178ab9
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-muse/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  pykka,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-muse";
+  version = "0.0.33";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Muse";
+    hash = "sha256-CEPAPWtMrD+HljyqBB6EAyGVeOjzkvVoEywlE4XEJGs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    pykka
+  ];
+
+  pythonImportsCheck = [ "mopidy_muse" ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Mopidy web client with Snapcast support";
+    homepage = "https://github.com/cristianpb/muse";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-musicbox-webclient/default.nix b/pkgs/development/python-modules/mopidy-musicbox-webclient/default.nix
new file mode 100644
index 000000000000..367c2b948013
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-musicbox-webclient/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  mopidy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-musicbox-webclient";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pimusicbox";
+    repo = "mopidy-musicbox-webclient";
+    tag = "v${version}";
+    sha256 = "1lzarazq67gciyn6r8cdms0f7j0ayyfwhpf28z93ydb280mfrrb9";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Mopidy frontend extension and web client with additional features for Pi MusicBox";
+    homepage = "https://github.com/pimusicbox/mopidy-musicbox-webclient";
+    changelog = "https://github.com/pimusicbox/mopidy-musicbox-webclient/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-notify/default.nix b/pkgs/development/python-modules/mopidy-notify/default.nix
new file mode 100644
index 000000000000..173879676bd7
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-notify/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  mopidy,
+  setuptools,
+  pydbus,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-notify";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Notify";
+    hash = "sha256-8FT4O4k0wEsdHA1vJaOW9UamJ3QLyO47HwL5XcSU3Pc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [ "pykka" ];
+
+  dependencies = [
+    mopidy
+    pydbus
+  ];
+
+  nativeBuildInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mopidy_notify" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/phijor/mopidy-notify";
+    description = "Mopidy extension for showing desktop notifications on track change";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-podcast/default.nix b/pkgs/development/python-modules/mopidy-podcast/default.nix
new file mode 100644
index 000000000000..bba861d434ab
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-podcast/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  cachetools,
+  uritools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-podcast";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Podcast";
+    hash = "sha256-grNPVEVM2PlpYhBXe6sabFjWVB9+q+apIRjcHUxH52A=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    cachetools
+    uritools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mopidy_podcast" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/tkem/mopidy-podcast";
+    description = "Mopidy extension for browsing and playing podcasts";
+    license = licenses.asl20;
+    maintainers = [
+      maintainers.daneads
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-scrobbler/default.nix b/pkgs/development/python-modules/mopidy-scrobbler/default.nix
new file mode 100644
index 000000000000..6125af4ca031
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-scrobbler/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+  pylast,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-scrobbler";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-Scrobbler";
+    sha256 = "11vxgax4xgkggnq4fr1rh2rcvzspkkimck5p3h4phdj3qpnj0680";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    pylast
+  ];
+
+  # no tests implemented
+  doCheck = false;
+  pythonImportsCheck = [ "mopidy_scrobbler" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mopidy/mopidy-scrobbler";
+    description = "Mopidy extension for scrobbling played tracks to Last.fm";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jakeisnt ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-somafm/default.nix b/pkgs/development/python-modules/mopidy-somafm/default.nix
new file mode 100644
index 000000000000..9c987d7a6d0a
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-somafm/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-somafm";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-SomaFM";
+    sha256 = "DC0emxkoWfjGHih2C8nINBFByf521Xf+3Ks4JRxNPLM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "mopidy_somafm" ];
+
+  meta = with lib; {
+    homepage = "https://www.mopidy.com/";
+    description = "Mopidy extension for playing music from SomaFM";
+    license = licenses.mit;
+    maintainers = [ maintainers.nickhu ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-soundcloud/default.nix b/pkgs/development/python-modules/mopidy-soundcloud/default.nix
new file mode 100644
index 000000000000..e6c01fbd2a58
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-soundcloud/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  mopidy,
+  setuptools,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-soundcloud";
+  version = "3.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mopidy";
+    repo = "mopidy-soundcloud";
+    tag = "v${version}";
+    sha256 = "sha256-1Qqbfw6NZ+2K1w+abMBfWo0RAmIRbNyIErEmalmWJ0s=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    beautifulsoup4
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "mopidy_soundcloud" ];
+
+  meta = with lib; {
+    description = "Mopidy extension for playing music from SoundCloud";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-spotify/default.nix b/pkgs/development/python-modules/mopidy-spotify/default.nix
new file mode 100644
index 000000000000..2c6d4ca26e2f
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-spotify/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  mopidy,
+  nix-update-script,
+  setuptools,
+  pykka,
+  requests,
+  responses,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-spotify";
+  version = "5.0.0a3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mopidy";
+    repo = "mopidy-spotify";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pM+kqeWYiPXv9DZDBTgwiEwC6Sbqv6uz5vJ5odcixOw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    mopidy
+    pykka
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+  ];
+
+  pythonImportsCheck = [ "mopidy_spotify" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Mopidy extension for playing music from Spotify";
+    homepage = "https://github.com/mopidy/mopidy-spotify";
+    changelog = "https://github.com/mopidy/mopidy-spotify/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ getchoo ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-subidy/default.nix b/pkgs/development/python-modules/mopidy-subidy/default.nix
new file mode 100644
index 000000000000..03f2d16a24e8
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-subidy/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  mopidy,
+  setuptools,
+  py-sonic,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-subidy";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Prior99";
+    repo = "mopidy-subidy";
+    tag = version;
+    sha256 = "0c5ghhhrj5v3yp4zmll9ari6r5c6ha8c1izwqshvadn40b02q7xz";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    py-sonic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mopidy_subidy" ];
+
+  meta = with lib; {
+    homepage = "https://www.mopidy.com/";
+    description = "Mopidy extension for playing music from a Subsonic-compatible Music Server";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ wenngle ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-tidal/default.nix b/pkgs/development/python-modules/mopidy-tidal/default.nix
new file mode 100644
index 000000000000..1e5e26f9efb4
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-tidal/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mopidy,
+  poetry-core,
+  tidalapi,
+  pytestCheckHook,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "Mopidy-Tidal";
+  version = "0.3.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tehkillerbee";
+    repo = "mopidy-tidal";
+    tag = "v${version}";
+    hash = "sha256-wqx/30UQVm1fEwP/bZeW7TtzGfn/wI0klQnFr9E3AOs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    mopidy
+    tidalapi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  enabledTestPaths = [ "tests/" ];
+
+  meta = {
+    description = "Mopidy extension for playing music from Tidal";
+    homepage = "https://github.com/tehkillerbee/mopidy-tidal";
+    changelog = "https://github.com/tehkillerbee/mopidy-tidal/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-tunein/default.nix b/pkgs/development/python-modules/mopidy-tunein/default.nix
new file mode 100644
index 000000000000..2138982ca8b8
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-tunein/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  mopidy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-tunein";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Mopidy-TuneIn";
+    sha256 = "01y1asylscr73yqx071imhrzfzlg07wmqqzkdvpgm6r35marc2li";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+  ];
+
+  pythonImportsCheck = [ "mopidy_tunein.tunein" ];
+
+  meta = with lib; {
+    description = "Mopidy extension for playing music from tunein";
+    homepage = "https://github.com/kingosticks/mopidy-tunein";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-youtube/default.nix b/pkgs/development/python-modules/mopidy-youtube/default.nix
new file mode 100644
index 000000000000..000602a6b050
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-youtube/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  mopidy,
+  pkgs,
+  extraPkgs ? pkgs: [ ],
+  setuptools,
+  beautifulsoup4,
+  cachetools,
+  pykka,
+  requests,
+  ytmusicapi,
+  yt-dlp,
+  vcrpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-youtube";
+  version = "3.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "natumbri";
+    repo = "mopidy-youtube";
+    tag = "v${version}";
+    hash = "sha256-iFt7r8Ljymc+grNJiOClTHkZOeo7AcYpcNc8tLMPROk=";
+  };
+
+  postPatch = ''
+    substituteInPlace mopidy_youtube/youtube.py \
+      --replace-fail 'youtube_dl_package = "youtube_dl"' 'youtube_dl_package = "yt_dlp"'
+    substituteInPlace tests/conftest.py \
+      --replace-fail 'import youtube_dl' 'import yt_dlp' \
+      --replace-fail 'patcher = mock.patch.object(youtube, "youtube_dl", spec=youtube_dl)' \
+      'patcher = mock.patch.object(youtube, "youtube_dl", spec=yt_dlp)' \
+      --replace-fail '"youtube_dl_package": "youtube_dl",' '"youtube_dl_package": "yt_dlp",'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    beautifulsoup4
+    cachetools
+    pykka
+    requests
+    ytmusicapi
+    yt-dlp
+  ]
+  ++ extraPkgs pkgs; # should we remove this? If we do, don't forget to also change the docs!
+
+  nativeCheckInputs = [
+    vcrpy
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Test requires a YouTube API key
+    "test_get_default_config"
+  ];
+
+  disabledTestPaths = [
+    # Disable tests which interact with Youtube
+    "tests/test_api.py"
+    "tests/test_backend.py"
+    "tests/test_youtube.py"
+  ];
+
+  pythonImportsCheck = [ "mopidy_youtube" ];
+
+  meta = with lib; {
+    description = "Mopidy extension for playing music from YouTube";
+    homepage = "https://github.com/natumbri/mopidy-youtube";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy-ytmusic/default.nix b/pkgs/development/python-modules/mopidy-ytmusic/default.nix
new file mode 100644
index 000000000000..cb8e3a85119e
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy-ytmusic/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mopidy,
+  setuptools,
+  ytmusicapi,
+  pytube,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy-ytmusic";
+  version = "0.3.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jmcdo29";
+    repo = "mopidy-ytmusic";
+    rev = "v${version}";
+    hash = "sha256-2o4fDtaIxRDvIiAGV/9qK/00BmYXasBUwW03fxFcDAU=";
+  };
+
+  postPatch = ''
+    # only setup.py has up to date dependencies
+    rm pyproject.toml
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    mopidy
+    ytmusicapi
+    pytube
+  ];
+
+  pythonImportsCheck = [ "mopidy_ytmusic" ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/jmcdo29/mopidy-ytmusic/releases/tag/${src.rev}";
+    description = "Mopidy extension for playing music from YouTube Music";
+    homepage = "https://github.com/jmcdo29/mopidy-ytmusic";
+    license = licenses.asl20;
+    maintainers = [ maintainers.nickhu ];
+  };
+}
diff --git a/pkgs/development/python-modules/mopidy/default.nix b/pkgs/development/python-modules/mopidy/default.nix
new file mode 100644
index 000000000000..15eb162f3f54
--- /dev/null
+++ b/pkgs/development/python-modules/mopidy/default.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+  wrapGAppsNoGuiHook,
+  gst_all_1,
+  glib-networking,
+  gobject-introspection,
+  pipewire,
+  nixosTests,
+  setuptools,
+  gst-python,
+  pygobject3,
+  pykka,
+  requests,
+  tornado,
+  dbus-python,
+  python,
+  mopidy-bandcamp,
+  mopidy-listenbrainz,
+  mopidy-iris,
+  mopidy-jellyfin,
+  mopidy-local,
+  mopidy-moped,
+  mopidy-mopify,
+  mopidy-mpd,
+  mopidy-mpris,
+  mopidy-muse,
+  mopidy-musicbox-webclient,
+  mopidy-notify,
+  mopidy-podcast,
+  mopidy-scrobbler,
+  mopidy-somafm,
+  mopidy-soundcloud,
+  mopidy-spotify,
+  mopidy-tidal,
+  mopidy-tunein,
+  mopidy-youtube,
+  mopidy-ytmusic,
+  mopidy-subidy,
+}:
+
+buildPythonPackage rec {
+  pname = "mopidy";
+  version = "3.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mopidy";
+    repo = "mopidy";
+    tag = "v${version}";
+    hash = "sha256-2OFav2HaQq/RphmZxLyL1n3suwzt1Y/d4h33EdbStjk=";
+  };
+
+  nativeBuildInputs = [ wrapGAppsNoGuiHook ];
+
+  buildInputs =
+    with gst_all_1;
+    [
+      glib-networking
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-ugly
+      gst-plugins-rs
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pipewire ];
+
+  propagatedNativeBuildInputs = [ gobject-introspection ];
+
+  propagatedBuildInputs = [ gobject-introspection ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    gst-python
+    pygobject3
+    pykka
+    requests
+    setuptools
+    tornado
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ dbus-python ];
+
+  # There are no tests
+  doCheck = false;
+
+  passthru = {
+    inherit python;
+    extensions = {
+      inherit
+        mopidy-bandcamp
+        mopidy-listenbrainz
+        mopidy-iris
+        mopidy-jellyfin
+        mopidy-local
+        mopidy-moped
+        mopidy-mopify
+        mopidy-mpd
+        mopidy-mpris
+        mopidy-muse
+        mopidy-musicbox-webclient
+        mopidy-notify
+        mopidy-podcast
+        mopidy-scrobbler
+        mopidy-somafm
+        mopidy-soundcloud
+        mopidy-spotify
+        mopidy-tidal
+        mopidy-tunein
+        mopidy-youtube
+        mopidy-ytmusic
+        mopidy-subidy
+        ;
+    };
+    tests = {
+      inherit (nixosTests) mopidy;
+    };
+  };
+
+  meta = {
+    homepage = "https://www.mopidy.com/";
+    description = "Extensible music server that plays music from local disk, Spotify, SoundCloud, and more";
+    mainProgram = "mopidy";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.fpletz ];
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a388c14de2a5..81ce5177dbe7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1080,7 +1080,54 @@ mapAliases {
   mono4 = mono6; # Added 2025-08-25
   mono5 = mono6; # Added 2025-08-25
   mono-addins = throw "mono-addins has been removed due to its dependency on the removed mono4. Consider alternative frameworks or migrate to newer .NET technologies."; # Added 2025-08-25
-  monotoneViz = throw "monotoneViz was removed because it relies on a broken version of graphviz"; # Added 2025-10-19
+  monotoneViz = throw "monotoneViz was removed because it relies on a broken version of graphviz"; # added 2025-10-19
+  mopidy-bandcamp = mopidy.extensions.mopidy-bandcamp; # added 2025-10-30
+  mopidy-iris = mopidy.extensions.mopidy-iris; # added 2025-10-30
+  mopidy-jellyfin = mopidy.extensions.mopidy-jellyfin; # added 2025-10-30
+  mopidy-listenbrainz = mopidy.extensions.mopidy-listenbrainz; # added 2025-10-30
+  mopidy-local = mopidy.extensions.mopidy-local; # added 2025-10-30
+  mopidy-moped = mopidy.extensions.mopidy-moped; # added 2025-10-30
+  mopidy-mopify = mopidy.extensions.mopidy-mopify; # added 2025-10-30
+  mopidy-mpd = mopidy.extensions.mopidy-mpd; # added 2025-10-30
+  mopidy-mpris = mopidy.extensions.mopidy-mpris; # added 2025-10-30
+  mopidy-muse = mopidy.extensions.mopidy-muse; # added 2025-10-30
+  mopidy-musicbox-webclient = mopidy.extensions.mopidy-musicbox-webclient; # added 2025-10-30
+  mopidy-notify = mopidy.extensions.mopidy-notify; # added 2025-10-30
+  mopidy-podcast = mopidy.extensions.mopidy-podcast; # added 2025-10-30
+  mopidy-scrobbler = mopidy.extensions.mopidy-scrobbler; # added 2025-10-30
+  mopidy-somafm = mopidy.extensions.mopidy-somafm; # added 2025-10-30
+  mopidy-soundcloud = mopidy.extensions.mopidy-soundcloud; # added 2025-10-30
+  mopidy-spotify = mopidy.extensions.mopidy-spotify; # added 2025-10-30
+  mopidy-subidy = mopidy.extensions.mopidy-subidy; # added 2025-10-30
+  mopidy-tidal = mopidy.extensions.mopidy-tidal; # added 2025-10-30
+  mopidy-tunein = mopidy.extensions.mopidy-tunein; # added 2025-10-30
+  mopidy-youtube = mopidy.extensions.mopidy-youtube; # added 2025-10-30
+  mopidy-ytmusic = mopidy.extensions.mopidy-ytmusic; # added 2025-10-30
+  mopidyPackages.mopidy = mopidy; # added 2025-10-30
+  mopidyPackages.mopidy-bandcamp = mopidy.extensions.mopidy-bandcamp; # added 2025-10-30
+  mopidyPackages.mopidy-iris = mopidy.extensions.mopidy-iris; # added 2025-10-30
+  mopidyPackages.mopidy-jellyfin = mopidy.extensions.mopidy-jellyfin; # added 2025-10-30
+  mopidyPackages.mopidy-listenbrainz = mopidy.extensions.mopidy-listenbrainz; # added 2025-10-30
+  mopidyPackages.mopidy-local = mopidy.extensions.mopidy-local; # added 2025-10-30
+  mopidyPackages.mopidy-moped = mopidy.extensions.mopidy-moped; # added 2025-10-30
+  mopidyPackages.mopidy-mopify = mopidy.extensions.mopidy-mopify; # added 2025-10-30
+  mopidyPackages.mopidy-mpd = mopidy.extensions.mopidy-mpd; # added 2025-10-30
+  mopidyPackages.mopidy-mpris = mopidy.extensions.mopidy-mpris; # added 2025-10-30
+  mopidyPackages.mopidy-muse = mopidy.extensions.mopidy-muse; # added 2025-10-30
+  mopidyPackages.mopidy-musicbox-webclient = mopidy.extensions.mopidy-musicbox-webclient; # added 2025-10-30
+  mopidyPackages.mopidy-notify = mopidy.extensions.mopidy-notify; # added 2025-10-30
+  mopidyPackages.mopidy-podcast = mopidy.extensions.mopidy-podcast; # added 2025-10-30
+  mopidyPackages.mopidy-scrobbler = mopidy.extensions.mopidy-scrobbler; # added 2025-10-30
+  mopidyPackages.mopidy-somafm = mopidy.extensions.mopidy-somafm; # added 2025-10-30
+  mopidyPackages.mopidy-soundcloud = mopidy.extensions.mopidy-soundcloud; # added 2025-10-30
+  mopidyPackages.mopidy-spotify = mopidy.extensions.mopidy-spotify; # added 2025-10-30
+  mopidyPackages.mopidy-subidy = mopidy.extensions.mopidy-subidy; # added 2025-10-30
+  mopidyPackages.mopidy-tidal = mopidy.extensions.mopidy-tidal; # added 2025-10-30
+  mopidyPackages.mopidy-tunein = mopidy.extensions.mopidy-tunein; # added 2025-10-30
+  mopidyPackages.mopidy-youtube = mopidy.extensions.mopidy-youtube; # added 2025-10-30
+  mopidyPackages.mopidy-ytmusic = mopidy.extensions.mopidy-ytmusic; # added 2025-10-30
+  mopidyPackages.python = python; # added 2025-10-30
+  mopidyPackages.pythonPackages = pythonPackages; # added 2025-10-30
   moralerspace-hwnf = throw "moralerspace-hwnf has been removed, use moralerspace-hw instead."; # Added 2025-08-30
   moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4576fe48dc9d..0db89e59dfc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11508,37 +11508,7 @@ with pkgs;
 
   moolticute = libsForQt5.callPackage ../applications/misc/moolticute { };
 
-  mopidyPackages = recurseIntoAttrs (
-    callPackages ../applications/audio/mopidy {
-      python = python3;
-    }
-  );
-
-  inherit (mopidyPackages)
-    mopidy
-    mopidy-listenbrainz
-    mopidy-bandcamp
-    mopidy-iris
-    mopidy-jellyfin
-    mopidy-local
-    mopidy-moped
-    mopidy-mopify
-    mopidy-mpd
-    mopidy-mpris
-    mopidy-muse
-    mopidy-musicbox-webclient
-    mopidy-notify
-    mopidy-podcast
-    mopidy-scrobbler
-    mopidy-somafm
-    mopidy-soundcloud
-    mopidy-spotify
-    mopidy-subidy
-    mopidy-tidal
-    mopidy-tunein
-    mopidy-youtube
-    mopidy-ytmusic
-    ;
+  mopidy = with python3Packages; toPythonApplication mopidy;
 
   mpg123 = callPackage ../applications/audio/mpg123 {
     jack = libjack2;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb44f2fd32d3..c12e19d57f53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9864,6 +9864,52 @@ self: super: with self; {
 
   mopeka-iot-ble = callPackage ../development/python-modules/mopeka-iot-ble { };
 
+  mopidy = callPackage ../development/python-modules/mopidy { };
+
+  mopidy-bandcamp = callPackage ../development/python-modules/mopidy-bandcamp { };
+
+  mopidy-iris = callPackage ../development/python-modules/mopidy-iris { };
+
+  mopidy-jellyfin = callPackage ../development/python-modules/mopidy-jellyfin { };
+
+  mopidy-listenbrainz = callPackage ../development/python-modules/mopidy-listenbrainz { };
+
+  mopidy-local = callPackage ../development/python-modules/mopidy-local { };
+
+  mopidy-moped = callPackage ../development/python-modules/mopidy-moped { };
+
+  mopidy-mopify = callPackage ../development/python-modules/mopidy-mopify { };
+
+  mopidy-mpd = callPackage ../development/python-modules/mopidy-mpd { };
+
+  mopidy-mpris = callPackage ../development/python-modules/mopidy-mpris { };
+
+  mopidy-muse = callPackage ../development/python-modules/mopidy-muse { };
+
+  mopidy-musicbox-webclient = callPackage ../development/python-modules/mopidy-musicbox-webclient { };
+
+  mopidy-notify = callPackage ../development/python-modules/mopidy-notify { };
+
+  mopidy-podcast = callPackage ../development/python-modules/mopidy-podcast { };
+
+  mopidy-scrobbler = callPackage ../development/python-modules/mopidy-scrobbler { };
+
+  mopidy-somafm = callPackage ../development/python-modules/mopidy-somafm { };
+
+  mopidy-soundcloud = callPackage ../development/python-modules/mopidy-soundcloud { };
+
+  mopidy-spotify = callPackage ../development/python-modules/mopidy-spotify { };
+
+  mopidy-subidy = callPackage ../development/python-modules/mopidy-subidy { };
+
+  mopidy-tidal = callPackage ../development/python-modules/mopidy-tidal { };
+
+  mopidy-tunein = callPackage ../development/python-modules/mopidy-tunein { };
+
+  mopidy-youtube = callPackage ../development/python-modules/mopidy-youtube { };
+
+  mopidy-ytmusic = callPackage ../development/python-modules/mopidy-ytmusic { };
+
   mopidyapi = callPackage ../development/python-modules/mopidyapi { };
 
   more-itertools = callPackage ../development/python-modules/more-itertools { };
