From: "Alejandro Soto" <alejandro@34project.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xandikos: optionally depend on python-systemd to support socket activation
Date: Mon, 28 Jul 2025 20:32:47 +0000
Message-ID: <429187.patch.76a8aa72fc0b@nixpkgs.nixlore.dev>
In-Reply-To: <429187@nixpkgs.nixlore.dev>
References: <429187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429187/commits/76a8aa72fc0b9f9096f32e014f3912aa9c1e2fa2
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xandikos/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
index e522d56bee4e..5bd9176ebc91 100644
--- a/pkgs/by-name/xa/xandikos/package.nix
+++ b/pkgs/by-name/xa/xandikos/package.nix
@@ -3,6 +3,7 @@
   lib,
   nixosTests,
   python3Packages,
+  withSystemd ? false,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -23,17 +24,22 @@ python3Packages.buildPythonApplication rec {
     setuptools
   ];
 
-  dependencies = with python3Packages; [
-    aiohttp
-    aiohttp-openmetrics
-    dulwich
-    defusedxml
-    icalendar
-    jinja2
-    multidict
-    pytz
-    vobject
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      aiohttp
+      aiohttp-openmetrics
+      dulwich
+      defusedxml
+      icalendar
+      jinja2
+      multidict
+      pytz
+      vobject
+    ]
+    ++ lib.optionals withSystemd [
+      systemd
+    ];
 
   passthru.tests.xandikos = nixosTests.xandikos;
 
