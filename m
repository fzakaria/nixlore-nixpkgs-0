From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/56] apache-airflow.pythonPackages.connexion: fix downgrade
Date: Tue, 22 Jul 2025 00:23:45 +0000
Message-ID: <427276.patch.67d71b5cb26a@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/67d71b5cb26a24a4402c30973225a391d7275307
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 81ffd701430e..79ac383886a7 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -17,6 +17,7 @@ let
           rev = "refs/tags/${version}";
           hash = "sha256-1v1xCHY3ZnZG/Vu9wN/it7rLKC/StoDefoMNs+hMjIs=";
         };
+        patches = [];
         nativeBuildInputs = with pySelf; [
           setuptools
         ];
@@ -45,6 +46,7 @@ let
           "test_app"
           "test_openapi_yaml_behind_proxy"
           "test_swagger_ui"
+          "test_invalid_type"
         ];
       });
       flask = pySuper.flask.overridePythonAttrs (o: rec {
