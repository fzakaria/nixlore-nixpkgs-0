From: "Silico_Biomancer" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi.packages.plex: Add plex-for-kodi to Kodi addons
Date: Fri, 22 Aug 2025 06:48:53 +0000
Message-ID: <435793.patch.ba0d0d88ce18@nixpkgs.nixlore.dev>
In-Reply-To: <435793@nixpkgs.nixlore.dev>
References: <435793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435793/commits/ba0d0d88ce18691886c433e340603a0cb4ce8c20
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Create default.nix for Plex for Kodi add-on

* Add Nix expression for Plex for Kodi add-on.

* kodi.packages.plex: Add plex-for-kodi to the list of Kodi addons

* add template directory patch

* kodi.packages.plex: Remove src meta, run nix formatter

* note patch redundency
---
 .../kodi/addons/plex-for-kodi/default.nix     | 51 ++++++++++++
 .../plex-for-kodi/plex-template-dir.patch     | 79 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 +
 3 files changed, 132 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/plex-for-kodi/plex-template-dir.patch

diff --git a/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix b/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix
new file mode 100644
index 000000000000..086dce6bc82b
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/plex-for-kodi/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  addonDir,
+  buildKodiAddon,
+  fetchFromGitHub,
+  addonUpdateScript,
+  kodi-six,
+  six,
+  requests,
+}:
+
+buildKodiAddon rec {
+  pname = "plex";
+  namespace = "script.plex";
+  version = "0.7.9-rev4";
+
+  src = fetchFromGitHub {
+    owner = "pannal";
+    repo = "plex-for-kodi";
+    rev = "v${version}";
+    sha256 = "sha256-rNxTz3SKHHBm0WDCoZ/foJN2pBBiyI3a/tOdQdOCuXA=";
+  };
+
+  # Plex for Kodi writes to its own directory by default, needs to be patched to a non-store path.
+  # Once https://github.com/pannal/plex-for-kodi/pull/219 is merged, this can be replaced with a smaller patch that just sets the environment variable INSTALLATION_DIR_AVOID_WRITE, e.g. adding to main.py:
+  # import os; os.environ("INSTALLATION_DIR_AVOID_WRITE") = True
+  patches = [ ./plex-template-dir.patch ];
+
+  propagatedBuildInputs = [
+    six
+    requests
+    kodi-six
+  ];
+
+  passthru = {
+    updateScript = addonUpdateScript {
+      attrPath = "kodi.packages.plex";
+    };
+  };
+
+  postInstall = ''
+    mv /build/source/addon.xml $out${addonDir}/${namespace}/
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.plex.tv";
+    description = "Unofficial Plex for Kodi add-on";
+    license = licenses.gpl2Only;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/plex-for-kodi/plex-template-dir.patch b/pkgs/applications/video/kodi/addons/plex-for-kodi/plex-template-dir.patch
new file mode 100644
index 000000000000..28309f8f1226
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/plex-for-kodi/plex-template-dir.patch
@@ -0,0 +1,79 @@
+diff --git a/lib/_included_packages/plexnet/gdm.py b/lib/_included_packages/plexnet/gdm.py
+index ccc540ae..3dce02a3 100644
+--- a/lib/_included_packages/plexnet/gdm.py
++++ b/lib/_included_packages/plexnet/gdm.py
+@@ -28,7 +28,7 @@ class GDMDiscovery(object):
+         from . import plexapp
+         return util.INTERFACE.getPreference("gdm_discovery", True) and self.thread and self.thread.is_alive()
+
+-    '''
++    r'''
+     def discover(self):
+         # Only allow discovery if enabled and not currently running
+         self._close = False
+diff --git a/lib/templating/core.py b/lib/templating/core.py
+index 30a53392..e0249e1d 100644
+--- a/lib/templating/core.py
++++ b/lib/templating/core.py
+@@ -7,6 +7,7 @@ from kodi_six import xbmcvfs, xbmc
+ from ibis.context import ContextDict
+ from lib.logging import log as LOG, log_error as ERROR
+ from .util import deep_update
++from ..util import PROFILE
+ from lib.os_utils import fast_iglob
+ from .filters import *
+
+@@ -59,11 +60,22 @@ class TemplateEngine(object):
+     TEMPLATES = None
+
+     def init(self, target_dir, template_dir, custom_template_dir):
+-        self.target_dir = target_dir
++        # Redirect template write target_dir to writable addon_data
++        writable_base = os.path.join(PROFILE, "resources/skins/Main/1080i")
++        os.makedirs(writable_base, exist_ok=True)
++        # Link media dir into addon dir, so templates can access it via relative path
++        link_path = os.path.join(PROFILE, "resources/skins/Main/media")
++        if not os.path.exists(link_path):
++            os.symlink(
++                os.path.join(os.path.dirname(target_dir), "media"),
++                link_path,
++                True
++            )
++        self.target_dir = writable_base
+         self.template_dir = template_dir
+         self.custom_template_dir = custom_template_dir
+         self.get_available_templates()
+-        paths = [custom_template_dir, template_dir]
++        paths = [custom_template_dir, self.template_dir]
+
+         LOG("Looking for templates in: {}", paths)
+         self.prepare_loader(paths)
+diff --git a/lib/windows/kodigui.py b/lib/windows/kodigui.py
+index be7ef154..e8cc09b9 100644
+--- a/lib/windows/kodigui.py
++++ b/lib/windows/kodigui.py
+@@ -4,6 +4,7 @@ from __future__ import absolute_import
+ import threading
+ import time
+ import traceback
++import os
+
+ from kodi_six import xbmc
+ from kodi_six import xbmcgui
+@@ -41,13 +42,14 @@ class BaseFunctions(object):
+
+     @classmethod
+     def open(cls, **kwargs):
+-        window = cls(cls.xmlFile, cls.path, cls.theme, cls.res, **kwargs)
++        window = cls(cls.xmlFile, util.PROFILE, cls.theme, cls.res, **kwargs)
+         window.modal()
+         return window
+
+     @classmethod
+     def create(cls, show=True, **kwargs):
+-        window = cls(cls.xmlFile, cls.path, cls.theme, cls.res, **kwargs)
++        window = cls(cls.xmlFile, util.PROFILE, cls.theme, cls.res, **kwargs)
++
+         if show:
+             window.show()
+             if xbmcgui.getCurrentWindowId() < 13000:
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index a6ea94c70478..b401629cda1b 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -129,6 +129,8 @@ let
 
     netflix = callPackage ../applications/video/kodi/addons/netflix { };
 
+    plex-for-kodi = callPackage ../applications/video/kodi/addons/plex-for-kodi { };
+
     orftvthek = callPackage ../applications/video/kodi/addons/orftvthek { };
 
     radioparadise = callPackage ../applications/video/kodi/addons/radioparadise { };
