From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/43] gns3-gui: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:39 +0000
Message-ID: <481332.patch.eafc7365fb4e@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/eafc7365fb4eb6c3ee2d8a0092ef42af4a525ba1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/gui.nix | 25 +++++++++--------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
index 451162118522..ef9eb9cda64b 100644
--- a/pkgs/applications/networking/gns3/gui.nix
+++ b/pkgs/applications/networking/gns3/gui.nix
@@ -39,21 +39,16 @@ pythonPackages.buildPythonApplication rec {
 
   propagatedBuildInputs = [ qt5.qtwayland ];
 
-  dependencies =
-    with pythonPackages;
-    [
-      distro
-      jsonschema
-      psutil
-      pyqt5
-      sentry-sdk
-      setuptools
-      sip
-      truststore
-    ]
-    ++ lib.optionals (pythonOlder "3.9") [
-      importlib-resources
-    ];
+  dependencies = with pythonPackages; [
+    distro
+    jsonschema
+    psutil
+    pyqt5
+    sentry-sdk
+    setuptools
+    sip
+    truststore
+  ];
 
   dontWrapQtApps = true;
 
