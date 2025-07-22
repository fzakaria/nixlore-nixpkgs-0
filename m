From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/55] apache-airflow.pythonPackages.flask-login: downgrade to 0.6.3 release
Date: Tue, 22 Jul 2025 00:26:36 +0000
Message-ID: <427277.patch.57802373c141@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/57802373c141d138c1858d2b424162cbec8ba381
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index c4d06020b00e..98f4dad70fe4 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -63,6 +63,15 @@ let
       flask-appbuilder = pySuper.flask-appbuilder.overridePythonAttrs (o: {
         meta.broken = false;
       });
+      flask-login = pySuper.flask-login.overridePythonAttrs (o: rec {
+        version = "0.6.3";
+        src = fetchPypi {
+          pname = "Flask-Login";
+          inherit version;
+          hash = "sha256-XiPRSmB+8SgGxplZC4nQ8ODWe67sWZ11lHv5wUczAzM=";
+        };
+        nativeBuildInputs = [ pySelf.setuptools ];
+      });
       # a knock-on effect from overriding the sqlalchemy version
       flask-sqlalchemy = pySuper.flask-sqlalchemy.overridePythonAttrs (o: {
         src = fetchPypi {
