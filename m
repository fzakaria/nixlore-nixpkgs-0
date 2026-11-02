From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.datalad: 1.3.4 -> 1.7.4
Date: Mon, 02 Nov 2026 23:57:08 +0000
Message-ID: <582474.patch.62d31a36ae27@nixpkgs.nixlore.dev>
In-Reply-To: <582474@nixpkgs.nixlore.dev>
References: <582474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582474/commits/62d31a36ae2709e120e7a88b8a18819052704c6e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/datalad/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 6bad8d875948..f604b9e40c4d 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -4,7 +4,6 @@
   setuptools,
   stdenv,
   fetchFromGitHub,
-  pythonAtLeast,
   installShellFiles,
   git,
   versioneer,
@@ -20,6 +19,7 @@
   annexremote,
   looseversion,
   git-annex,
+  giturlparse,
   # downloaders
   boto3,
   keyrings-alt,
@@ -48,16 +48,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalad";
-  version = "1.3.4";
+  version = "1.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad";
     tag = finalAttrs.version;
-    hash = "sha256-5PAHHN+dgMAxqUZn3vXWsoesw3lQMy6Q8nUJYa4SofM=";
+    hash = "sha256-Z29wsWG9+1aNwEezlDBmkUWC5O44CQJOucJxLzIyGng=";
   };
 
+  # Hash variance between Darwin and Linux
+  postFetch = ''
+    rm -rf docs
+    rm CLAUDE.md
+  '';
+
   postPatch = ''
     # Remove vendorized versioneer.py
     rm versioneer.py
@@ -79,6 +85,7 @@ buildPythonPackage (finalAttrs: {
     ++ finalAttrs.passthru.optional-dependencies.publish;
 
   optional-dependencies = {
+    # order matches upstream pyproject.toml
     core = [
       platformdirs
       chardet
@@ -91,6 +98,7 @@ buildPythonPackage (finalAttrs: {
       tqdm
       annexremote
       looseversion
+      giturlparse
     ]
     ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ];
     downloaders = [
