From: "beh _95842" <bk_anubis_gg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mopidy-listenbrainz: init 0.3.0
Date: Wed, 16 Jul 2025 22:08:51 +0000
Message-ID: <425939.patch.bbb906562db3@nixpkgs.nixlore.dev>
In-Reply-To: <425939@nixpkgs.nixlore.dev>
References: <425939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425939/commits/bbb906562db368f74c509470e419bf0ac41f3159
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/default.nix    |  2 ++
 .../audio/mopidy/listenbrainz.nix             | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy/listenbrainz.nix

diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index f7c71866accb..8ca531e5392c 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -14,6 +14,8 @@ lib.makeScope newScope (
 
     mopidy-bandcamp = callPackage ./bandcamp.nix { };
 
+    mopidy-listenbrainz = callPackage ./listenbrainz.nix { };
+
     mopidy-iris = callPackage ./iris.nix { };
 
     mopidy-jellyfin = callPackage ./jellyfin.nix { };
diff --git a/pkgs/applications/audio/mopidy/listenbrainz.nix b/pkgs/applications/audio/mopidy/listenbrainz.nix
new file mode 100644
index 000000000000..cf402f85d2c8
--- /dev/null
+++ b/pkgs/applications/audio/mopidy/listenbrainz.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  pythonPackages,
+  fetchFromGitHub,
+  mopidy,
+}:
+
+pythonPackages.buildPythonApplication rec {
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
+    pythonPackages.setuptools
+  ];
+
+  dependencies = [
+    mopidy
+    pythonPackages.musicbrainzngs
+  ];
+
+  meta = {
+    homepage = "https://github.com/suaviloquence/mopidy-listenbrainz";
+    description = "Mopidy extension for recording played tracks and getting recommendations to Listenbrainz, a libre alternative to Last.fm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bohanubis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4783550d2c29..764248001932 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13119,6 +13119,7 @@ with pkgs;
 
   inherit (mopidyPackages)
     mopidy
+    mopidy-listenbrainz
     mopidy-bandcamp
     mopidy-iris
     mopidy-jellyfin
