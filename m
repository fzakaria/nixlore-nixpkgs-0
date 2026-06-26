From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbus-fast: fix tests on darwin
Date: Fri, 26 Jun 2026 02:34:34 +0000
Message-ID: <535453.patch.20e3e57bcd15@nixpkgs.nixlore.dev>
In-Reply-To: <535453@nixpkgs.nixlore.dev>
References: <535453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535453/commits/20e3e57bcd15049fad6a804e36062d5cab9e6747
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wheel already builds on Darwin; only the check phase failed there, which
broke the whole derivation and its dependents. The test bus now starts, so the
suite runs and passes.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../python-modules/dbus-fast/default.nix      | 34 ++++++++++++++-----
 .../dbus-fast/session.darwin.conf             | 10 ++++++
 2 files changed, 36 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/dbus-fast/session.darwin.conf

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 3c2836d28232..cfcacb4c40ff 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -11,6 +11,7 @@
   pytest-cov-stub,
   python,
   setuptools,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -55,16 +56,33 @@ buildPythonPackage (finalAttrs: {
     "dbus_fast.message"
   ];
 
-  checkPhase = ''
-    runHook preCheck
+  checkPhase =
+    let
+      setupSessionConf =
+        if stdenv.hostPlatform.isDarwin then
+          # The session.conf that dbus ships on Darwin listens via launchd, which is
+          # not available inside the build sandbox. Generate one that listens on a
+          # private unix socket so dbus-run-session can spin up a throwaway bus for
+          # the tests, the same way it does on Linux.
+          ''
+            sessionConf="$TMPDIR/session.conf"
+            substitute ${./session.darwin.conf} "$sessionConf" --subst-var TMPDIR
+          ''
+        else
+          "sessionConf=${dbus}/share/dbus-1/session.conf";
+    in
+    ''
+      runHook preCheck
 
-    # test_peer_interface times out
-    dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      ${python.interpreter} -m pytest -k "not test_peer_interface"
+      ${setupSessionConf}
 
-    runHook postCheck
-  '';
+      # test_peer_interface times out
+      dbus-run-session \
+        --config-file="$sessionConf" \
+        ${python.interpreter} -m pytest -k "not test_peer_interface"
+
+      runHook postCheck
+    '';
 
   meta = {
     description = "Faster version of dbus-next";
diff --git a/pkgs/development/python-modules/dbus-fast/session.darwin.conf b/pkgs/development/python-modules/dbus-fast/session.darwin.conf
new file mode 100644
index 000000000000..544015dd529d
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-fast/session.darwin.conf
@@ -0,0 +1,10 @@
+<!DOCTYPE busconfig PUBLIC "-//freedesktop//DTD D-Bus Bus Configuration 1.0//EN" "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+<busconfig>
+  <type>session</type>
+  <listen>unix:tmpdir=@TMPDIR@</listen>
+  <policy context="default">
+    <allow send_destination="*"/>
+    <allow eavesdrop="true"/>
+    <allow own="*"/>
+  </policy>
+</busconfig>
