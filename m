From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:15 +0000
Message-ID: <512046.patch.be4e8924d2e0@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/be4e8924d2e0e956f9f60edb880c6f7f2a761d1d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../funkwhale/fix-root-filesystem-tests.patch | 25 +++++++++++++++++++
 .../by-name/fu/funkwhale/mutagen-compat.patch | 13 ++++++++++
 pkgs/by-name/fu/funkwhale/package.nix         | 24 +++++++++++++-----
 3 files changed, 56 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch
 create mode 100644 pkgs/by-name/fu/funkwhale/mutagen-compat.patch

diff --git a/pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch b/pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch
new file mode 100644
index 000000000000..64c29be769a0
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch
@@ -0,0 +1,25 @@
+diff --git a/tests/music/test_views.py b/tests/music/test_views.py
+index e922c801e..5fc7b1404 100644
+--- a/tests/music/test_views.py
++++ b/tests/music/test_views.py
+@@ -21,6 +21,12 @@ from funkwhale_api.music import models, serializers, views
+ from funkwhale_api.users import authentication as users_authentication
+ 
+ DATA_DIR = os.path.dirname(os.path.abspath(__file__))
++
++
++@pytest.fixture
++def fake_fs(fs):
++    fs.add_real_directory(DATA_DIR)
++    yield fs
+ 
+ 
+ @pytest.mark.parametrize("scope", ["all", "domain"])
+@@ -363,6 +369,7 @@ def test_serve_file_in_place_utf8(
+     assert path == expected.encode("utf-8")
+ 
+ 
++@pytest.mark.usefixtures("fake_fs")
+ @pytest.mark.parametrize(
+     "proxy,serve_path,expected",
+     [
diff --git a/pkgs/by-name/fu/funkwhale/mutagen-compat.patch b/pkgs/by-name/fu/funkwhale/mutagen-compat.patch
new file mode 100644
index 000000000000..6a00543133b4
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/mutagen-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/music/test_utils.py b/tests/music/test_utils.py
+index 92bce1274..da567f5df 100644
+--- a/tests/music/test_utils.py
++++ b/tests/music/test_utils.py
+@@ -31,7 +31,7 @@ def test_guess_mimetype_try_using_extension_if_fail(wrong, factories, mocker):
+         ("sample.flac", {"bitrate": 1608000, "length": 0.001}),
+         ("test.mp3", {"bitrate": 8000, "length": 267.70285714285717}),
+         ("test.ogg", {"bitrate": 112000, "length": 1}),
+-        ("test.opus", {"bitrate": 0, "length": 1}),  # This Opus file lacks a bitrate
++        ("test.opus", {"bitrate": 106472, "length": 1}),  # Mutagen >= 1.47 computes bitrate
+     ],
+ )
+ def test_get_audio_file_data(name, expected):
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 92df8171347c..64bbb92c783b 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -64,6 +64,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # prevent duplicate tracks when filtering by artist on M2M relations
     ./fix-artist-tracks-count-distinct.patch
 
+    # fix test failures in sandboxed build environment (pyfakefs for media root)
+    ./fix-root-filesystem-tests.patch
+
+    # fix test expectations for mutagen >= 1.47
+    ./mutagen-compat.patch
+
     # normalize audio/x-flac to audio/flac for native browser playback
     ./normalize-flac-mimetype.patch
   ];
@@ -180,11 +186,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
-    DATABASE_URL="postgresql:///$PGDATABASE?host=$PGHOST&user=$PGUSER" \
-    FUNKWHALE_URL="https://example.com" \
-    DJANGO_SETTINGS_MODULE="config.settings.local" \
-    CACHE_URL="redis://127.0.0.1:$redisTestPort/0" \
-    python -m django migrate --no-input
+    (
+      export DATABASE_URL="postgresql:///$PGDATABASE?host=$PGHOST&user=$PGUSER"
+      export FUNKWHALE_URL="https://example.com"
+      export DJANGO_SETTINGS_MODULE="config.settings.local"
+      export CACHE_URL="redis://127.0.0.1:$redisTestPort/0"
+
+      python -m django migrate --no-input
+      python -m pytest tests/music
+    )
 
     runHook postCheck
   '';
@@ -194,7 +204,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   passthru = {
     python = python3;
-    tests = { inherit (nixosTests) funkwhale; };
+    tests = {
+      inherit (nixosTests) funkwhale;
+    };
 
     static = runCommand "funkwhale-static" { } ''
       FUNKWHALE_URL="https://example.com" \
