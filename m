From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] quodlibet: fix build for structuredAttrs
Date: Thu, 19 Feb 2026 17:08:09 +0000
Message-ID: <492178.patch.22c1cb381b00@nixpkgs.nixlore.dev>
In-Reply-To: <492178@nixpkgs.nixlore.dev>
References: <492178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492178/commits/22c1cb381b0042c32b209c374117b7c1b9e1bd7c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 50 ++++++++++---------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index d1740db71df6..afade20b517c 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -140,21 +140,6 @@ python3.pkgs.buildPythonApplication rec {
     pytest-xdist
   ]);
 
-  pytestFlags = [
-    # missing translation strings in potfiles
-    "--deselect=tests/test_po.py::TPOTFILESIN::test_missing"
-    # require networking
-    "--deselect=tests/plugin/test_covers.py::test_live_cover_download"
-    "--deselect=tests/test_browsers_iradio.py::TInternetRadio::test_click_add_station"
-    # upstream does actually not enforce source code linting
-    "--ignore=tests/quality"
-    # marked as flaky, breaks in sandbox
-    "--deselect=tests/test_library_file.py::TWatchedFileLibrary::test_watched_adding"
-  ]
-  ++ lib.optionals (withXineBackend || !withGstPlugins) [
-    "--ignore=tests/plugin/test_replaygain.py"
-  ];
-
   env.LC_ALL = "en_US.UTF-8";
 
   preCheck = ''
@@ -162,15 +147,32 @@ python3.pkgs.buildPythonApplication rec {
     export XDG_DATA_DIRS="$out/share:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_ICON_DIRS:$XDG_DATA_DIRS"
   '';
 
-  checkPhase = ''
-    runHook preCheck
-
-    xvfb-run -s '-screen 0 1920x1080x24' \
-      dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
-      pytest $pytestFlags
-
-    runHook postCheck
-  '';
+  checkPhase =
+    let
+      pytestFlags = [
+        # missing translation strings in potfiles
+        "--deselect=tests/test_po.py::TPOTFILESIN::test_missing"
+        # require networking
+        "--deselect=tests/plugin/test_covers.py::test_live_cover_download"
+        "--deselect=tests/test_browsers_iradio.py::TInternetRadio::test_click_add_station"
+        # upstream does actually not enforce source code linting
+        "--ignore=tests/quality"
+        # marked as flaky, breaks in sandbox
+        "--deselect=tests/test_library_file.py::TWatchedFileLibrary::test_watched_adding"
+      ]
+      ++ lib.optionals (withXineBackend || !withGstPlugins) [
+        "--ignore=tests/plugin/test_replaygain.py"
+      ];
+    in
+    ''
+      runHook preCheck
+
+      xvfb-run -s '-screen 0 1920x1080x24' \
+        dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
+        pytest ${lib.concatStringsSep " " pytestFlags}
+
+      runHook postCheck
+    '';
 
   preFixup = lib.optionalString (kakasi != null) ''
     gappsWrapperArgs+=(--prefix PATH : ${lib.getBin kakasi})
