From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aio-pika: 9.6.2 -> 10.0.0
Date: Sun, 30 Aug 2026 10:32:26 +0000
Message-ID: <557968.patch.6c6e08896beb@nixpkgs.nixlore.dev>
In-Reply-To: <557968@nixpkgs.nixlore.dev>
References: <557968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557968/commits/6c6e08896bebc1a623365028dbc97ac42a6983d0
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to match the aiormq 6.9.2 -> 7.0.0 bump in the previous commit:
9.6.2 pins aiormq<7,>=6.8, which the new aiormq no longer satisfies.

10.0.1 also exists but, like several recent aiormq tags, has an
unbumped pyproject.toml (still says version = "10.0.0"), so this
uses 10.0.0 instead to keep the derivation's version and the wheel's
metadata in sync. 10.0.0 pins aiormq>=7,<8, matching.

Assisted-by: Claude Code (Sonnet 5)
---
 pkgs/development/python-modules/aio-pika/default.nix | 10 ++++------
 pkgs/development/python-modules/aiormq/default.nix   |  3 ---
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index f796ea035470..68310200b5e6 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -3,34 +3,32 @@
   aiormq,
   buildPythonPackage,
   fetchFromGitHub,
-  pyprojectVersionPatchHook,
   uv-build,
   yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-pika";
-  version = "9.6.2";
+  version = "10.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = finalAttrs.version;
-    hash = "sha256-N5MjFIolMRTTn4aV1NskBwonB/8FSuEZETumUrAa02Y=";
+    hash = "sha256-bCpO2E8cfu96sTMN+aJfrEcPidbIgYSuEkpsbBtkFr4=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.26,<0.10.0" uv_build
+      --replace-fail "uv_build>=0.9.26,<0.12" uv_build
   '';
 
   pythonRelaxDeps = [ "aiormq" ];
 
   build-system = [ uv-build ];
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   dependencies = [
     aiormq
     yarl
diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
index 2d199b3322af..76dc37af0412 100644
--- a/pkgs/development/python-modules/aiormq/default.nix
+++ b/pkgs/development/python-modules/aiormq/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pamqp,
   uv-build,
-  pyprojectVersionPatchHook,
   yarl,
 }:
 
@@ -28,8 +27,6 @@ buildPythonPackage rec {
 
   build-system = [ uv-build ];
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   dependencies = [
     pamqp
     yarl
