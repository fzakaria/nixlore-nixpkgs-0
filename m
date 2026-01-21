From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.parfive: fix python 3.14 compatibility
Date: Wed, 21 Jan 2026 15:58:34 +0000
Message-ID: <482331.patch.ddb9facbc713@nixpkgs.nixlore.dev>
In-Reply-To: <482331@nixpkgs.nixlore.dev>
References: <482331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482331/commits/ddb9facbc713f324677b53287279b2db15c8fc4c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/parfive/default.nix | 14 +++++++++-----
 .../parfive/fix-python-3-14-compat.patch           | 14 ++++++++++++++
 2 files changed, 23 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/parfive/fix-python-3-14-compat.patch

diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
index 7c506fb134d7..5c2dbb3dab69 100644
--- a/pkgs/development/python-modules/parfive/default.nix
+++ b/pkgs/development/python-modules/parfive/default.nix
@@ -21,18 +21,22 @@
   tqdm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "parfive";
   version = "2.2.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cadair";
     repo = "parfive";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DIjS2q/SOrnLspomLHk8ZJ+krdzMyQfbIpXxad30s1k=";
   };
 
-  pyproject = true;
+  patches = [
+    # SyntaxError: 'return' in a 'finally' block
+    ./fix-python-3-14-compat.patch
+  ];
 
   build-system = [ setuptools-scm ];
 
@@ -72,8 +76,8 @@ buildPythonPackage rec {
     description = "HTTP and FTP parallel file downloader";
     mainProgram = "parfive";
     homepage = "https://parfive.readthedocs.io/";
-    changelog = "https://github.com/Cadair/parfive/releases/tag/${src.tag}";
+    changelog = "https://github.com/Cadair/parfive/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sarahec ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/parfive/fix-python-3-14-compat.patch b/pkgs/development/python-modules/parfive/fix-python-3-14-compat.patch
new file mode 100644
index 000000000000..c4be169bf6dd
--- /dev/null
+++ b/pkgs/development/python-modules/parfive/fix-python-3-14-compat.patch
@@ -0,0 +1,14 @@
+diff --git a/parfive/downloader.py b/parfive/downloader.py
+index 7a4116b..370ea78 100644
+--- a/parfive/downloader.py
++++ b/parfive/downloader.py
+@@ -317,8 +317,7 @@ class Downloader:
+                     task.cancel()
+                 dl_results = await asyncio.gather(*tasks, return_exceptions=True)
+ 
+-            finally:
+-                return self._format_results(dl_results, main_pb)
++            return self._format_results(dl_results, main_pb)
+ 
+     def _format_results(self, retvals, main_pb):
+         # Squash all nested lists into a single flat list
