From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/56] apache-airflow.pythonPackages.pendulum: downgrade to 2.x release
Date: Tue, 22 Jul 2025 00:23:33 +0000
Message-ID: <427276.patch.0bad9015937b@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/0bad9015937b822eff720cbd09f5c890b85649a7
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 4af06fb09d07..67fd95ca5e84 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -81,6 +81,28 @@ let
             --replace '[tool.pytest.ini_options]' '[tool.notpytest.ini_options]'
         '';
       });
+      pendulum = pySuper.pendulum.overridePythonAttrs (o: rec {
+        version = "2.1.2";
+
+        src = fetchPypi {
+          inherit version;
+          inherit (o) pname;
+          sha256 = "b06a0ca1bfe41c990bbf0c029f0b6501a7f2ec4e38bfec730712015e8860f207";
+        };
+        postPatch = "";
+        patches = [];
+
+        preBuild = ''
+          export HOME=$TMPDIR
+        '';
+
+        nativeBuildInputs = [];
+        build-system = with pySelf; [ poetry-core ];
+        dependencies = with pySelf; [ python-dateutil pytzdata ];
+
+        # No tests
+        doCheck = false;
+      });
       pytest-httpbin = pySuper.pytest-httpbin.overridePythonAttrs (o: rec {
         version = "1.0.2";
         src = fetchFromGitHub {
