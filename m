From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doujinshi-dl: rename from nhentai
Date: Sun, 06 Sep 2026 17:47:08 +0000
Message-ID: <560622.patch.683086a0463d@nixpkgs.nixlore.dev>
In-Reply-To: <560622@nixpkgs.nixlore.dev>
References: <560622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560622/commits/683086a0463df05299092bfaf7be9af43005a11c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doujinshi-dl/package.nix | 71 ++++++++++++++++++++++++
 pkgs/by-name/nh/nhentai/package.nix      | 71 ------------------------
 2 files changed, 71 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/do/doujinshi-dl/package.nix
 delete mode 100644 pkgs/by-name/nh/nhentai/package.nix

diff --git a/pkgs/by-name/do/doujinshi-dl/package.nix b/pkgs/by-name/do/doujinshi-dl/package.nix
new file mode 100644
index 000000000000..ec210a22ef5a
--- /dev/null
+++ b/pkgs/by-name/do/doujinshi-dl/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchPypi,
+}:
+
+let
+  python =
+    let
+      packageOverrides = self: super: {
+        iso8601 = super.iso8601.overridePythonAttrs (old: rec {
+          version = "1.1.0";
+          src = fetchPypi {
+            pname = "iso8601";
+            inherit version;
+            hash = "sha256-MoEee4He7iBj6m0ulPiBmobR84EeSdI2I6QfqDK+8D8=";
+          };
+        });
+      };
+    in
+    python3.override {
+      inherit packageOverrides;
+      self = python;
+    };
+
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "nhentai";
+  version = "0.5.25";
+
+  src = fetchFromGitHub {
+    owner = "RicterZ";
+    repo = "doujinshi-dl";
+    rev = version;
+    hash = "sha256-KwcaCeeGeR6qSfraSYyf4VEims9YWB6j3HmpT8XSePo=";
+  };
+
+  # tests require a network connection
+  doCheck = false;
+
+  pyproject = true;
+
+  build-system = with python.pkgs; [
+    poetry-core
+  ];
+
+  dependencies = with python.pkgs; [
+    requests
+    soupsieve
+    beautifulsoup4
+    tabulate
+    iso8601
+    urllib3
+    httpx
+    chardet
+  ];
+
+  pythonRelaxDeps = [
+    "tabulate"
+    "urllib3"
+  ];
+
+  meta = {
+    homepage = "https://github.com/RicterZ/doujinshi-dl";
+    description = "CLI tool for downloading doujinshi from adult site(s)";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "nhentai";
+  };
+}
diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
deleted file mode 100644
index ec210a22ef5a..000000000000
--- a/pkgs/by-name/nh/nhentai/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  fetchPypi,
-}:
-
-let
-  python =
-    let
-      packageOverrides = self: super: {
-        iso8601 = super.iso8601.overridePythonAttrs (old: rec {
-          version = "1.1.0";
-          src = fetchPypi {
-            pname = "iso8601";
-            inherit version;
-            hash = "sha256-MoEee4He7iBj6m0ulPiBmobR84EeSdI2I6QfqDK+8D8=";
-          };
-        });
-      };
-    in
-    python3.override {
-      inherit packageOverrides;
-      self = python;
-    };
-
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "nhentai";
-  version = "0.5.25";
-
-  src = fetchFromGitHub {
-    owner = "RicterZ";
-    repo = "doujinshi-dl";
-    rev = version;
-    hash = "sha256-KwcaCeeGeR6qSfraSYyf4VEims9YWB6j3HmpT8XSePo=";
-  };
-
-  # tests require a network connection
-  doCheck = false;
-
-  pyproject = true;
-
-  build-system = with python.pkgs; [
-    poetry-core
-  ];
-
-  dependencies = with python.pkgs; [
-    requests
-    soupsieve
-    beautifulsoup4
-    tabulate
-    iso8601
-    urllib3
-    httpx
-    chardet
-  ];
-
-  pythonRelaxDeps = [
-    "tabulate"
-    "urllib3"
-  ];
-
-  meta = {
-    homepage = "https://github.com/RicterZ/doujinshi-dl";
-    description = "CLI tool for downloading doujinshi from adult site(s)";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "nhentai";
-  };
-}
