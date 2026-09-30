From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.100.1 -> 1.102.1
Date: Wed, 30 Sep 2026 02:31:50 +0000
Message-ID: <568471.patch.2a94a9f82a2d@nixpkgs.nixlore.dev>
In-Reply-To: <568471@nixpkgs.nixlore.dev>
References: <568471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568471/commits/2a94a9f82a2d62b581f0265fc69fc3fb3c29573c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/litellm/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 1bc556f80e3f..a092c0cddfbc 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -39,6 +39,7 @@
   polars,
   prisma,
   prometheus-client,
+  psycopg,
   pydantic,
   pydantic-settings,
   pyjwt,
@@ -56,6 +57,7 @@
   soundfile,
   tiktoken,
   tokenizers,
+  tomlkit,
   uvicorn,
   uvloop,
   websockets,
@@ -65,14 +67,14 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.100.1";
+  version = "1.102.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${version}";
-    hash = "sha256-tJZyZKaicIs+frpOEk3x5x6I4ZC3MTZ3HaCcPoFt/dA=";
+    hash = "sha256-Mb5K0AmvS8N+Bya+i3BZTQtu4BWYcdgk3UieJ8xET7w=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -89,12 +91,12 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-BSYMyX6ZzfDEPB1UxQ2kapgjzvDyK0NZlTl1g3NsH0Q=";
+    hash = "sha256-zbDWVIg0ly+VP9t9eA/md0CxUKCKBJWHLgG13EUZ4rY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "maturin==1.9.4" "maturin==${maturin.version}"
+      --replace-fail "maturin==1.15.0" "maturin==${maturin.version}"
   '';
 
   dependencies = [
@@ -139,6 +141,7 @@ buildPythonPackage rec {
       rich
       rq
       soundfile
+      tomlkit
       uvloop
       uvicorn
       websockets
@@ -151,6 +154,7 @@ buildPythonPackage rec {
       google-cloud-iam
       google-cloud-kms
       prisma
+      psycopg
       # FIXME package redisvl
       resend
     ];
