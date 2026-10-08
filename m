From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] esphome: fix makeWrapperArgs
Date: Thu, 08 Oct 2026 18:09:59 +0000
Message-ID: <571813.patch.d5fa13f7d404@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/d5fa13f7d404c5fe399d0760ad0270011cdfe55d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esphome/package.nix | 37 ++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 119a28bf5c96..8e40728ad134 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -104,20 +104,35 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     # platformio is used in esphome/platformio_api.py
     # esptool is used in esphome/__main__.py
     # git is used in esphome/git.py
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        platformio
-        esptool
-        git
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      platformio
+      esptool
+      git
+    ])
+
     # The dashboard requires esphome to be importable
     # dependencies are added to show better error messages
-    "--prefix PYTHONPATH : $out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]}"
-    "--set ESPHOME_USE_SUBPROCESS ''"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    "$out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
+
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ stdenv.cc.cc ])
+
+    "--set"
+    "ESPHOME_USE_SUBPROCESS"
+    "''"
+
     # https://github.com/NixOS/nixpkgs/issues/362193
-    "--set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python'"
+    "--set"
+    "PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION"
+    "'python'"
   ];
 
   # Needed for tests
