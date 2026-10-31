From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-webui: 0.12.3 -> 0.12.5
Date: Sat, 31 Oct 2026 04:28:58 +0000
Message-ID: <581266.patch.000671b2cca5@nixpkgs.nixlore.dev>
In-Reply-To: <581266@nixpkgs.nixlore.dev>
References: <581266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581266/commits/000671b2cca5595d376920aff78f06338a7540cc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/open-webui/open-webui/releases/tag/v0.12.5
Changelog: https://github.com/open-webui/open-webui/releases/tag/v0.12.4
Diff: https://github.com/open-webui/open-webui/compare/v0.12.3...v0.12.5
---
 pkgs/by-name/op/open-webui/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index f8479f58d5e3..a4b68b7c46b6 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.12.3";
+  version = "0.12.5";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-UQhaXOJhgP8icVLX0Uctloq6mSMzy7pQhcIZTV162vk=";
+    hash = "sha256-goF+GkNFiT0E6zu2+gZU6j0zfOiuqDa/UDNbD8H+kXg=";
   };
 
   # we need datasets_3 for SpeechT5 embeddings
@@ -35,7 +35,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-AhZ6y7BExh7+CpCEo0gDeeu0eJ78SXzYG7HkqkCb0+s=";
+    npmDepsHash = "sha256-/TQOAtz5mVfglV0VdCvTxhtAPpTRZQq4chSp3qX+Kfo=";
 
     npmFlags = [ "--force" ];
 
@@ -43,12 +43,13 @@ let
     # Until this is solved, running python packages from the browser will not work.
     postPatch = ''
       substituteInPlace package.json \
-        --replace-fail "npm run pyodide:fetch && vite build" "vite build"
+        --replace-fail "npm run pyodide:fetch && " ""
     '';
 
-    env.CYPRESS_INSTALL_BINARY = "0"; # disallow cypress from downloading binaries in sandbox
-    env.ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
-    env.NODE_OPTIONS = "--max-old-space-size=8192";
+    env = {
+      CYPRESS_INSTALL_BINARY = "0"; # disallow cypress from downloading binaries in sandbox
+      ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
+    };
 
     preBuild = ''
       tar xf ${pyodide} -C static/
@@ -126,6 +127,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       googleapis-common-protos
       hiredis
       httpx
+      httpx2
       itsdangerous
       joserfc
       langchain
