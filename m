From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tensorflow{,-bin}: remove file that incorrectl sets RTLD_GLOBAL and causes symbol collisions
Date: Sun, 09 Aug 2026 18:00:04 +0000
Message-ID: <550860.patch.4e6554b41900@nixpkgs.nixlore.dev>
In-Reply-To: <550860@nixpkgs.nixlore.dev>
References: <550860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550860/commits/4e6554b419000b4fd5295c8dbf4af5197a6c1316
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/bin.nix         |  6 ++++++
 .../python-modules/tensorflow/default.nix     | 20 ++++++++++++-------
 2 files changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 8bdde2a34e6e..e924159df5f9 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -107,6 +107,12 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optional (!isPy3k) mock;
 
+  # Don't set RTLD_GLOBAL by removing file only meant to ship in static builds.
+  # https://github.com/tensorflow/tensorflow/commit/5720ab7845de0b2a2e2f5fdf547d2515d39a20b9
+  postInstall = ''
+    rm $out/${python.sitePackages}/tensorflow/python/pywrap_dlopen_global_flags.py
+  '';
+
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
 
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index ddaa3a9a981f..9a841dd9580d 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -628,13 +628,19 @@ buildPythonPackage {
       -e "s/'protobuf[^']*',/'protobuf',/"
   '';
 
-  # Upstream has a pip hack that results in bin/tensorboard being in both tensorflow
-  # and the propagated input tensorboard, which causes environment collisions.
-  # Another possibility would be to have tensorboard only in the buildInputs
-  # https://github.com/tensorflow/tensorflow/blob/v1.7.1/tensorflow/tools/pip_package/setup.py#L79
-  postInstall = ''
-    rm $out/bin/tensorboard
-  '';
+  postInstall =
+    # Upstream has a pip hack that results in bin/tensorboard being in both tensorflow
+    # and the propagated input tensorboard, which causes environment collisions.
+    # Another possibility would be to have tensorboard only in the buildInputs
+    # https://github.com/tensorflow/tensorflow/blob/v1.7.1/tensorflow/tools/pip_package/setup.py#L79
+    ''
+      rm $out/bin/tensorboard
+    ''
+    # Don't set RTLD_GLOBAL by removing file only meant to ship in static builds.
+    # https://github.com/tensorflow/tensorflow/commit/5720ab7845de0b2a2e2f5fdf547d2515d39a20b9
+    + ''
+      rm $out/${python.sitePackages}/tensorflow/python/pywrap_dlopen_global_flags.py
+    '';
 
   setupPyGlobalFlags = [
     "--project_name"
