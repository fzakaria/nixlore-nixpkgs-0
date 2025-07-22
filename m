From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/56] apache-airflow: build with python311
Date: Tue, 22 Jul 2025 00:23:37 +0000
Message-ID: <427276.patch.4ce39403584b@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/4ce39403584b2a5ad455e2694d9e0b62700f9f6f
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/package.nix b/pkgs/by-name/ap/apache-airflow/package.nix
index 970f51901379..c4d06020b00e 100644
--- a/pkgs/by-name/ap/apache-airflow/package.nix
+++ b/pkgs/by-name/ap/apache-airflow/package.nix
@@ -2,11 +2,11 @@
   fetchFromGitHub,
   fetchpatch,
   fetchPypi,
-  python3,
+  python311,
 }:
 
 let
-  python = python3.override {
+  python = python311.override {
     self = python;
     packageOverrides = pySelf: pySuper: {
       connexion = pySuper.connexion.overridePythonAttrs (o: rec {
