From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: fix package reference in setup hook
Date: Mon, 23 Feb 2026 20:46:21 +0000
Message-ID: <493437.patch.cf10b6fcdcdc@nixpkgs.nixlore.dev>
In-Reply-To: <493437@nixpkgs.nixlore.dev>
References: <493437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493437/commits/cf10b6fcdcdc7a54218c098c1fe205b5435cc8ff
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After ceec85b3f773e9fc2308e72279c796c6c9c5e125, `@out@` incorrectly referenced the setup hook instead of the actual package.
---
 .../development/libraries/qt-6/hooks/qtbase-setup-hook.sh | 8 ++++----
 .../development/libraries/qt-6/modules/qtbase/default.nix | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index c70bf22759de..46f6fc0f159a 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -1,13 +1,13 @@
 if [[ -n "${__nix_qtbase-}" ]]; then
     # Throw an error if a different version of Qt was already set up.
-    if [[ "$__nix_qtbase" != "@out@" ]]; then
+    if [[ "$__nix_qtbase" != "@finalPackageOut@" ]]; then
         echo >&2 "Error: detected mismatched Qt dependencies:"
-        echo >&2 "    @out@"
+        echo >&2 "    @finalPackageOut@"
         echo >&2 "    $__nix_qtbase"
         exit 1
     fi
 else # Only set up Qt once.
-    __nix_qtbase="@out@"
+    __nix_qtbase="@finalPackageOut@"
 
     qtPluginPrefix=@qtPluginPrefix@
     qtQmlPrefix=@qtQmlPrefix@
@@ -16,7 +16,7 @@ else # Only set up Qt once.
     . @fix_qt_module_paths@
 
     # Build tools are often confused if QMAKE is unset.
-    export QMAKE=@out@/bin/qmake
+    export QMAKE=@finalPackageOut@/bin/qmake
 
     export QMAKEPATH=
 
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 040041f93b3c..a7992901d394 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -330,6 +330,9 @@ stdenv.mkDerivation {
 
   dontWrapQtApps = true;
 
+  # workaround to correctly reference the actual package in the final setup hook
+  finalPackageOut = placeholder "out";
+
   setupHook =
     let
       hook = makeSetupHook {
