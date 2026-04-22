From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lomiri.lomiri-ui-toolkit: Fix FTBFS after qtbase changes
Date: Wed, 22 Apr 2026 09:15:20 +0000
Message-ID: <512310.patch.16c855b0cce1@nixpkgs.nixlore.dev>
In-Reply-To: <512310@nixpkgs.nixlore.dev>
References: <512310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512310/commits/16c855b0cce1c93ec68b30964307f8f0168b33ac
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/qml/lomiri-ui-toolkit/default.nix        | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 59375bf5a143..050a538c9dc1 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -131,13 +131,20 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString (!withQt6) ''
     for subproject in po app-launch-profiler lomiri-ui-toolkit-launcher; do
       substituteInPlace $subproject/$subproject.pro \
-        --replace-fail "\''$\''$[QT_INSTALL_PREFIX]" "$out" \
-        --replace-warn "\''$\''$[QT_INSTALL_LIBS]" "$out/lib"
+        --replace-fail '$$[QT_INSTALL_PREFIX]' "$out"
     done
 
     # Install apicheck tool into bin
     substituteInPlace apicheck/apicheck.pro \
-      --replace-fail "\''$\''$[QT_INSTALL_LIBS]/lomiri-ui-toolkit" "$out/bin"
+      --replace-fail '$$[QT_INSTALL_LIBS]/lomiri-ui-toolkit' "$out/bin"
+
+    substituteInPlace \
+      src/LomiriMetrics/LomiriMetrics.pro \
+      src/LomiriMetrics/lttng/lttng.pro \
+      --replace-fail '$$[QT_INSTALL_PLUGINS]' "$out/${qtbase.qtPluginPrefix}"
+
+    substituteInPlace features/lomiri_qml_plugin.prf \
+      --replace-fail '$$[QT_INSTALL_QML]' "$out/${qtbase.qtQmlPrefix}"
 
     substituteInPlace documentation/documentation.pro \
       --replace-fail '/usr/share/doc' '$$PREFIX/share/doc' \
