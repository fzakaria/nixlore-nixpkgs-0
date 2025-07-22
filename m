From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/55] apache-airflow.pythonPackages.pytzdata: bring back removed package
Date: Tue, 22 Jul 2025 00:26:51 +0000
Message-ID: <427277.patch.18732316d799@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/18732316d799e0f436041b34ff029cda4974309a
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 61175f2a28b9..e93dec75b6c3 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   fetchpatch,
   fetchPypi,
+  lib,
   python311,
 }:
 
@@ -144,6 +145,26 @@ let
         };
       });
 
+      pytzdata = pySuper.buildPythonPackage rec {
+        pname = "pytzdata";
+        version = "2020.1";
+        format = "setuptools";
+
+        src = fetchPypi {
+          inherit pname version;
+          sha256 = "3efa13b335a00a8de1d345ae41ec78dd11c9f8807f522d39850f2dd828681540";
+        };
+
+        # No tests
+        doCheck = false;
+
+        meta = with lib; {
+          description = "Timezone database for Python";
+          homepage = "https://github.com/sdispater/pytzdata";
+          license = licenses.mit;
+        };
+      };
+
       rich-argparse = pySuper.rich-argparse.overridePythonAttrs (o: {
         disabledTests = (o.disabledTests or []) ++ [ "test_generated_usage" ];
       });
