From: "dniku" <spinner_eardrum721@simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deluge: vendor importlib entrypoint patch
Date: Tue, 04 Aug 2026 09:30:52 +0000
Message-ID: <549078.patch.eb7518933cf4@nixpkgs.nixlore.dev>
In-Reply-To: <549078@nixpkgs.nixlore.dev>
References: <549078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549078/commits/eb7518933cf4396704dcd55777f2bb34af8dc0b1
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/deluge/default.nix         |  8 +---
 .../use-importlib-for-ui-entrypoints.patch    | 45 +++++++++++++++++++
 2 files changed, 47 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/deluge/use-importlib-for-ui-entrypoints.patch

diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 6f2dbda9f6f1..0f9783496bc3 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchpatch,
   fetchurl,
   intltool,
   libtorrent-rasterbar-2_0_x,
@@ -34,11 +33,8 @@ let
       patches = [
         # https://github.com/deluge-torrent/deluge/pull/514
         ./replace-pyopenssl-certificate-generation.patch
-        (fetchpatch {
-          name = "deluge-use-importlib-for-ui-entrypoints.patch";
-          url = "https://github.com/deluge-torrent/deluge/commit/1a031d00094d4613667bcaadae57b548b7e1413b.patch";
-          hash = "sha256-KfACbRs1yVr5PsRrXLp/RD8YT3Ow71bvuPZyKMDRmOA=";
-        })
+        # https://github.com/deluge-torrent/deluge/pull/501
+        ./use-importlib-for-ui-entrypoints.patch
       ];
 
       propagatedBuildInputs =
diff --git a/pkgs/applications/networking/p2p/deluge/use-importlib-for-ui-entrypoints.patch b/pkgs/applications/networking/p2p/deluge/use-importlib-for-ui-entrypoints.patch
new file mode 100644
index 000000000000..fa5b34bf5c42
--- /dev/null
+++ b/pkgs/applications/networking/p2p/deluge/use-importlib-for-ui-entrypoints.patch
@@ -0,0 +1,45 @@
+--- a/deluge/common.py
++++ b/deluge/common.py
+@@ -25,6 +25,7 @@
+ from contextlib import closing
+ from datetime import datetime
+ from importlib import resources
++from importlib.metadata import distribution
+ from io import BytesIO
+ from pathlib import Path
+ from urllib.parse import unquote_plus, urljoin
+@@ -33,12 +34,6 @@
+ from deluge.decorators import deprecated
+ from deluge.error import InvalidPathError
+
+-try:
+-    from importlib.metadata import distribution
+-except ImportError:
+-    from pkg_resources import get_distribution as distribution
+-
+-
+ try:
+     import chardet
+ except ImportError:
+--- a/deluge/ui/ui_entry.py
++++ b/deluge/ui/ui_entry.py
+@@ -16,8 +16,7 @@
+ import logging
+ import os
+ import sys
+-
+-import pkg_resources
++from importlib.metadata import entry_points
+
+ import deluge.common
+ import deluge.configmanager
+@@ -32,7 +31,8 @@
+ def get_ui_entrypoints():
+     """Return a dict of loaded deluge.ui entry points, keyed by name."""
+     ui_entrypoints = {}
+-    for entrypoint in pkg_resources.iter_entry_points('deluge.ui'):
++    eps = entry_points(group='deluge.ui')
++    for entrypoint in eps.select():
+         try:
+             ui_entrypoints[entrypoint.name] = entrypoint.load()
+         except ImportError:
