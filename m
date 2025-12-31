From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] jetbrains: source builds: auto-update jps & restarter hashes
Date: Wed, 31 Dec 2025 10:33:31 +0000
Message-ID: <475552.patch.5377ba6952fe@nixpkgs.nixlore.dev>
In-Reply-To: <475552@nixpkgs.nixlore.dev>
References: <475552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475552/commits/5377ba6952feb3800fc443c95516b0e23fed4f19
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e221587d7b42464e45c2d22a863a5e394a87da8)
---
 .../editors/jetbrains/source/build.nix        | 21 +---------
 .../editors/jetbrains/source/jps_repo.nix     | 26 ++++++++++++
 .../editors/jetbrains/source/update.py        | 41 ++++++++++++++++---
 3 files changed, 64 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/source/jps_repo.nix

diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 5c53faae74dc..4fb2a2bf6b5a 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -9,6 +9,7 @@
   stdenv,
   stdenvNoCC,
   rustPlatform,
+  callPackage,
 
   ant,
   cmake,
@@ -134,25 +135,7 @@ let
     ];
   };
 
-  jpsRepo =
-    runCommand "jps-bootstrap-repository"
-      {
-        outputHashAlgo = "sha256";
-        outputHashMode = "recursive";
-        outputHash = jpsHash;
-        nativeBuildInputs = [
-          ant
-          jbr
-        ];
-      }
-      ''
-        ant -Duser.home=$out -Dbuild.dir=/build/tmp -f ${src}/platform/jps-bootstrap/jps-bootstrap-classpath.xml
-        find $out -type f \( \
-          -name \*.lastUpdated \
-          -o -name resolver-status.properties \
-          -o -name _remote.repositories \) \
-          -delete
-      '';
+  jpsRepo = callPackage ./jps_repo.nix { inherit jpsHash src jbr; };
 
   jps-bootstrap = stdenvNoCC.mkDerivation {
     pname = "jps-bootstrap";
diff --git a/pkgs/applications/editors/jetbrains/source/jps_repo.nix b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
new file mode 100644
index 000000000000..21e95592fb66
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/source/jps_repo.nix
@@ -0,0 +1,26 @@
+{
+  runCommand,
+  ant,
+  jbr,
+
+  jpsHash,
+  src,
+}:
+runCommand "jps-bootstrap-repository"
+  {
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = jpsHash;
+    nativeBuildInputs = [
+      ant
+      jbr
+    ];
+  }
+  ''
+    ant -Duser.home=$out -Dbuild.dir=/build/tmp -f ${src}/platform/jps-bootstrap/jps-bootstrap-classpath.xml
+    find $out -type f \( \
+      -name \*.lastUpdated \
+      -o -name resolver-status.properties \
+      -o -name _remote.repositories \) \
+      -delete
+  ''
diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
index a89600a0fa1b..8a5678ac82c3 100755
--- a/pkgs/applications/editors/jetbrains/source/update.py
+++ b/pkgs/applications/editors/jetbrains/source/update.py
@@ -1,8 +1,9 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
+#! nix-shell -i python3 -p python3 python3.pkgs.xmltodict nurl
 import os
 import subprocess
 import pprint
+import pathlib
 from argparse import ArgumentParser
 from xmltodict import parse
 from json import dump, loads
@@ -80,6 +81,32 @@ def prefetch_android(variant: str, buildNumber: str) -> str:
     return convert_hash_to_sri(prefetch.stdout.strip())
 
 
+def generate_restarter_hash(nixpkgs_path: str, root_path: str) -> str:
+    print("* Generating restarter Cargo hash...")
+    root_name = pathlib.Path(root_path).name
+    output = subprocess.run(["nurl", "--expr", f'''
+        (import {nixpkgs_path} {{}}).rustPlatform.buildRustPackage {{
+            name = "restarter";
+            src = {root_path};
+            sourceRoot = "{root_name}/native/restarter";
+            cargoHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+        }}
+    '''], capture_output=True, check=True, text=True)
+    return output.stdout.strip()
+
+
+def generate_jps_hash(nixpkgs_path: str, root_path: str) -> str:
+    print("* Generating jps repo hash...")
+    jps_repo_nix = pathlib.Path(__file__).parent.joinpath("jps_repo.nix").resolve()
+    output = subprocess.run(["nurl", "--expr", f'''
+        (import {nixpkgs_path} {{}}).callPackage {jps_repo_nix} {{
+            jbr = (import {nixpkgs_path} {{}}).jetbrains.jdk-no-jcef;
+            src = {root_path};
+            jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+        }}
+    '''], capture_output=True, check=True, text=True)
+    return output.stdout.strip()
+
 def get_args() -> (str, str):
     parser = ArgumentParser(
         description="Updates the IDEA / PyCharm source build infomations"
@@ -96,6 +123,10 @@ def main():
     idea_data = versions['x86_64-linux']['idea']
     pycharm_data = versions['x86_64-linux']['pycharm']
 
+    #                                     source<jetbr.<editr.<applc.<pkgs  <nixpkgs
+    nixpkgs_path = pathlib.Path(__file__).parent.parent.parent.parent.parent.parent.resolve()
+    assert nixpkgs_path.joinpath("pkgs").is_dir(), f"nixpkgs_path ({nixpkgs_path}) doesn't seem to point to the root of the repo, please check if things were moved."
+
     result = { 'idea-oss': {}, 'pycharm-oss': {} }
     result['idea-oss']['version'] = idea_data['version']
     result['idea-oss']['buildNumber'] = idea_data['build_number']
@@ -106,8 +137,8 @@ def main():
     print('Fetching IDEA info...')
     result['idea-oss']['ideaHash'], ideaOutPath = prefetch_intellij_community('idea', result['idea-oss']['buildNumber'])
     result['idea-oss']['androidHash'] = prefetch_android('idea', result['idea-oss']['buildNumber'])
-    result['idea-oss']['jpsHash'] = ''
-    result['idea-oss']['restarterHash'] = ''
+    result['idea-oss']['jpsHash'] = generate_jps_hash(nixpkgs_path, ideaOutPath)
+    result['idea-oss']['restarterHash'] = generate_restarter_hash(nixpkgs_path, ideaOutPath)
     result['idea-oss']['mvnDeps'] = 'idea_maven_artefacts.json'
     result['idea-oss']['repositories'] = jar_repositories(ideaOutPath)
     result['idea-oss']['kotlin-jps-plugin'] = {}
@@ -117,8 +148,8 @@ def main():
     print('Fetching PyCharm info...')
     result['pycharm-oss']['ideaHash'], pycharmOutPath = prefetch_intellij_community('pycharm', result['pycharm-oss']['buildNumber'])
     result['pycharm-oss']['androidHash'] = prefetch_android('pycharm', result['pycharm-oss']['buildNumber'])
-    result['pycharm-oss']['jpsHash'] = ''
-    result['pycharm-oss']['restarterHash'] = ''
+    result['pycharm-oss']['jpsHash'] = generate_jps_hash(nixpkgs_path, pycharmOutPath)
+    result['pycharm-oss']['restarterHash'] = generate_restarter_hash(nixpkgs_path, pycharmOutPath)
     result['pycharm-oss']['mvnDeps'] = 'pycharm_maven_artefacts.json'
     result['pycharm-oss']['repositories'] = jar_repositories(pycharmOutPath)
     result['pycharm-oss']['kotlin-jps-plugin'] = {}
