From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] {libsForQt5,qt6Packages}.pyotherside: Enable tests
Date: Fri, 27 Mar 2026 14:59:48 +0000
Message-ID: <504125.patch.e7a57acdb059@nixpkgs.nixlore.dev>
In-Reply-To: <504125@nixpkgs.nixlore.dev>
References: <504125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504125/commits/e7a57acdb059b93b542af642bc533159641002a9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtquicktests rely on installed directory structure to load the built QML module, so running those in installCheckPhase.
---
 .../libraries/pyotherside/default.nix         | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
index c9f1412b0457..a27be3b9908b 100644
--- a/pkgs/development/libraries/pyotherside/default.nix
+++ b/pkgs/development/libraries/pyotherside/default.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-2OYVULNW9EzssqodiVtL2EmhTSbefXpLkub3zFvNwNo=";
   };
 
+  postPatch = ''
+    substituteInPlace qtquicktests/run \
+      --replace-fail \
+        '-plugins ../src' \
+        '-plugins ../src -import $out/${qtbase.qtQmlPrefix} -import ${lib.getBin qtdeclarative}/${qtbase.qtQmlPrefix}'
+  '';
+
   nativeBuildInputs = [ qmake ];
   buildInputs = [
     python3
@@ -39,6 +46,30 @@ stdenv.mkDerivation rec {
   patches = [ ./qml-path.patch ];
   installTargets = [ "sub-src-install_subtargets" ];
 
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  checkPhase = ''
+    runHook preCheck
+
+    export QT_QPA_PLATFORM=minimal
+    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
+    ./tests/tests
+
+    runHook postCheck
+  '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    pushd qtquicktests
+    ./run
+    popd
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     description = "Asynchronous Python 3 Bindings for Qt ${lib.versions.major qtbase.version}";
     homepage = "https://thp.io/2011/pyotherside/";
