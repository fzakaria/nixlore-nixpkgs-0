From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.slack-bolt: 1.23.0 -> 1.26.0
Date: Tue, 07 Oct 2025 19:35:37 +0000
Message-ID: <449621.patch.934753c69144@nixpkgs.nixlore.dev>
In-Reply-To: <449621@nixpkgs.nixlore.dev>
References: <449621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449621/commits/934753c691447aa70a66563b56da68b5e4029abf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/slackapi/bolt-python/releases/tag/v1.26.0
---
 .../python-modules/slack-bolt/default.nix     | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
index 34b47d9bd157..8cae5fd6f945 100644
--- a/pkgs/development/python-modules/slack-bolt/default.nix
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -34,27 +34,23 @@
 
   # tests
   docker,
-  pytest-asyncio,
+  pytest-asyncio_0,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "slack-bolt";
-  version = "1.23.0";
+  version = "1.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "bolt-python";
     tag = "v${version}";
-    hash = "sha256-Aq7vLkrTeBVsY+xVwQhFmSqq8ik0yHEmPANtKyJZKTw=";
+    hash = "sha256-5VbljuIYuPNPVZ6OwK9GV0ZyCNtMH7aPogOoBaaVb5A=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"pytest-runner==6.0.1",' ""
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ slack-sdk ];
@@ -89,15 +85,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     docker
-    pytest-asyncio
+    pytest-asyncio_0
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ]
   ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   disabledTestPaths = [
