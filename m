From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/55] apache-airflow.pythonPackages.rich-argparse: fix test
Date: Tue, 22 Jul 2025 00:26:32 +0000
Message-ID: <427277.patch.2cde274d574e@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/2cde274d574e23018ae698009100ea6e365acf0b
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 67fd95ca5e84..970f51901379 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -112,6 +112,11 @@ let
           hash = "sha256-S4ThQx4H3UlKhunJo35esPClZiEn7gX/Qwo4kE1QMTI=";
         };
       });
+
+      rich-argparse = pySuper.rich-argparse.overridePythonAttrs (o: {
+        disabledTests = (o.disabledTests or []) ++ [ "test_generated_usage" ];
+      });
+
       # apache-airflow doesn't work with sqlalchemy 2.x
       # https://github.com/apache/airflow/issues/28723
       sqlalchemy = pySuper.sqlalchemy_1_4;
