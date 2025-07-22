From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/56] apache-airflow.pythonPackages.flask-session: downgrade to 0.5.0 release
Date: Tue, 22 Jul 2025 00:23:39 +0000
Message-ID: <427276.patch.3b73667efa2f@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/3b73667efa2f4005cdc73d76d2fc9a7831b9c93c
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 98f4dad70fe4..81ffd701430e 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -72,6 +72,20 @@ let
         };
         nativeBuildInputs = [ pySelf.setuptools ];
       });
+      flask-session = pySuper.flask-session.overridePythonAttrs (o: rec {
+        version = "0.5.0";
+        src = fetchFromGitHub {
+          owner = "pallets-eco";
+          repo = "flask-session";
+          rev = "refs/tags/${version}";
+          hash = "sha256-t8w6ZS4gBDpnnKvL3DLtn+rRLQNJbrT2Hxm4f3+a3Xc=";
+        };
+        pytestFlagsArray = [
+          "-k"
+          "'null_session or filesystem_session'"
+        ];
+        disabledTestPaths = [];
+      });
       # a knock-on effect from overriding the sqlalchemy version
       flask-sqlalchemy = pySuper.flask-sqlalchemy.overridePythonAttrs (o: {
         src = fetchPypi {
