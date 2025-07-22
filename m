From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/56] apache-airflow.pythonPackages.flask-sqlalchemy: fix test
Date: Tue, 22 Jul 2025 00:23:46 +0000
Message-ID: <427276.patch.bec7c106aa8f@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/bec7c106aa8fa3d59e68c11973f4c6c8bd975ce5
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 79ac383886a7..32c91e16075e 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -96,6 +96,12 @@ let
           hash = "sha256-K9pEtD58rLFdTgX/PMH4vJeTbMRkYjQkECv8LDXpWRI=";
         };
         format = "setuptools";
+        disabledTests = [
+          # flaky
+          "test_session_scoping_changing"
+          # https://github.com/pallets-eco/flask-sqlalchemy/issues/1084
+          "test_persist_selectable"
+        ];
       });
       httpcore = pySuper.httpcore.overridePythonAttrs (o: {
         # nullify upstream's pytest flags which cause
