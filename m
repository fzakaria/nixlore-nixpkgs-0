From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/55] apache-airflow.pythonPackages.werkzeug: downgrade to 2.2.x release
Date: Tue, 22 Jul 2025 00:26:30 +0000
Message-ID: <427277.patch.eddde04620ed@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/eddde04620eda03812daa31e525301f511cc947d
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 39 ++++++++++++++++++++--
 1 file changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 5ed986239f0e..4af06fb09d07 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   fetchPypi,
   python3,
 }:
@@ -19,9 +20,6 @@ let
         nativeBuildInputs = with pySelf; [
           setuptools
         ];
-        pythonRelaxDeps = [
-          "werkzeug"
-        ];
         propagatedBuildInputs = with pySelf; [
           aiohttp
           aiohttp-jinja2
@@ -96,6 +94,41 @@ let
       # https://github.com/apache/airflow/issues/28723
       sqlalchemy = pySuper.sqlalchemy_1_4;
 
+      werkzeug = pySuper.werkzeug.overridePythonAttrs (o: rec {
+        version = "2.2.3";
+        pyproject = null;
+        format = "setuptools";
+
+        src = fetchPypi {
+          pname = "Werkzeug";
+          inherit version;
+          hash = "sha256-LhzMlBfU2jWLnebxdOOsCUOR6h1PvvLWZ4ZdgZ39Cv4=";
+        };
+
+        patches = [
+          (fetchpatch {
+            url = "https://github.com/pallets/werkzeug/commit/4e5bdca7f8227d10cae828f8064fb98190ace4aa.patch";
+            hash = "sha256-83doVvfdpymlAB0EbfrHmuoKE5B2LJbFq+AY2xGpnl4=";
+          })
+        ];
+
+        nativeBuildInputs = [];
+
+        propagatedBuildInputs = with pySelf; [
+          markupsafe
+        ] ++ lib.optionals (!stdenv.isDarwin) [
+          # watchdog requires macos-sdk 10.13+
+          watchdog
+        ];
+
+        nativeCheckInputs = with pySelf; [
+          ephemeral-port-reserve
+          pytest-timeout
+          pytest-xprocess
+          pytestCheckHook
+        ];
+      });
+
       apache-airflow = pySelf.callPackage ./python-package.nix { };
     };
   };
