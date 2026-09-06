From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apache-airflow: fix working against release-26.05 branch
Date: Sun, 06 Sep 2026 16:16:48 +0000
Message-ID: <560592.patch.1b9506a2a25d@nixpkgs.nixlore.dev>
In-Reply-To: <560592@nixpkgs.nixlore.dev>
References: <560592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560592/commits/1b9506a2a25d8a8b997551c86d5e9d92290633ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix        | 9 +++++++++
 pkgs/by-name/ap/apache-airflow/python-package.nix | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 4d840f43eedd..8c496661cbbc 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -12,6 +12,15 @@ let
   python = python3.override {
     self = python;
     packageOverrides = pySelf: pySuper: {
+      structlog = pySuper.structlog.overridePythonAttrs (old: rec {
+        version = "26.1.0";
+        src = fetchFromGitHub {
+          owner = "hynek";
+          repo = "structlog";
+          tag = version;
+          hash = "sha256-Q31eqeRYAbwn6Cj3hkXfy3udeBHHglEk5/qTjKbBbL8=";
+        };
+      });
       apache-airflow = pySelf.callPackage ./python-package.nix { inherit enabledProviders; };
     };
   };
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 514d76940a84..262ad2b9789d 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -272,6 +272,8 @@ buildPythonPackage (
         sed -i -E 's/"trove-classifiers==[^"]+"/"trove-classifiers"/' pyproject.toml
         sed -i -E 's/"smmap==[^"]+"/"smmap"/' pyproject.toml
         sed -i -E 's/"pathspec==[^"]+"/"pathspec"/' pyproject.toml
+        sed -i -E 's/"croniter>=[^"]+"/"croniter"/' pyproject.toml
+        sed -i -E 's/"sqlalchemy\[asyncio\]>=[^"]+"/"sqlalchemy[asyncio]"/' pyproject.toml
 
         # Copy built UI assets
         cp -r ${airflowUi}/share/airflow/ui/dist src/airflow/ui/
