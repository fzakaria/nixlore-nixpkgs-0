From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] input-remapper: decouple routine install checks from the flaky upstream check
Date: Thu, 18 Dec 2025 10:39:40 +0000
Message-ID: <471966.patch.228cc82dde19@nixpkgs.nixlore.dev>
In-Reply-To: <471966@nixpkgs.nixlore.dev>
References: <471966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471966/commits/228cc82dde1915d8574347530870901aa2d99312
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/input-remapper/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
index 719953dc2c7e..dcd83870d094 100644
--- a/pkgs/tools/inputmethods/input-remapper/default.nix
+++ b/pkgs/tools/inputmethods/input-remapper/default.nix
@@ -66,7 +66,6 @@ in
     glib
     gobject-introspection
     pygobject3
-    udevCheckHook
   ]
   ++ maybeXmodmap;
 
@@ -81,9 +80,11 @@ in
     psutil
   ];
 
-  doCheck = withDoCheck;
-
-  nativeCheckInputs = [ psutil ];
+  # buildPythonApplication maps nativeCheckInputs to nativeInstallCheckInputs.
+  nativeCheckInputs = [
+    udevCheckHook
+  ]
+  ++ lib.optionals withDoCheck [ psutil ];
 
   pythonImportsCheck = [
     "evdev"
@@ -115,9 +116,7 @@ in
   # We only run tests in the unit folder, integration tests require UI
   # To allow tests which access the system and session DBUS to run, we start a dbus session
   # and bind it to both the system and session buses
-  installCheckPhase = ''
-    runHook preInstallCheck
-
+  upstreamCheck = lib.optionalString withDoCheck ''
     echo "<busconfig>
       <type>session</type>
       <listen>unix:tmpdir=$TMPDIR</listen>
@@ -145,7 +144,11 @@ in
       DBUS_SYSTEM_BUS_ADDRESS=unix:path=/build/system_bus_socket \
       ${dbus}/bin/dbus-run-session --config-file dbus.cfg \
       python tests/test.py --start-dir unit
+  '';
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+    eval "$upstreamCheck"
     runHook postInstallCheck
   '';
 
