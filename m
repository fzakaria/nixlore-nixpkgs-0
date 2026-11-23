From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gql: 4.0.0 -> 4.4.0
Date: Mon, 23 Nov 2026 21:37:33 +0000
Message-ID: <592278.patch.13711835e3ff@nixpkgs.nixlore.dev>
In-Reply-To: <592278@nixpkgs.nixlore.dev>
References: <592278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592278/commits/13711835e3ff96e06b54c6c62af758cc12d162b1
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gql/default.nix          | 6 ++++--
 pkgs/development/python-modules/graphql-core/default.nix | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 2ece9094ad0f..d30db46995c4 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -16,6 +16,7 @@
   requests,
   requests-toolbelt,
   setuptools,
+  tenacity,
   vcrpy,
   websockets,
   yarl,
@@ -23,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "gql";
-  version = "4.0.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "gql";
     tag = "v${version}";
-    hash = "sha256-bPdlFN6MRT6G9Mw2g2BBfsOGpQmT7pbRatpqa7CImSs=";
+    hash = "sha256-JsW+bbMWa7lQcebbAczbfKS4uzmI8Q9uU/tvq6aoevE=";
   };
 
   build-system = [ setuptools ];
@@ -39,6 +40,7 @@ buildPythonPackage rec {
     anyio
     backoff
     graphql-core
+    tenacity
     yarl
   ];
 
diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index b348cd12ef22..bf9e52e1f410 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   postPatch = ''
     # avoid big pytest-benchmark dependency
     substituteInPlace pyproject.toml \
-      --replace-fail "addopts = \"--benchmark-disable\"" ""
+      --replace-fail 'addopts = "--benchmark-disable"' ""
   '';
 
   build-system = [
