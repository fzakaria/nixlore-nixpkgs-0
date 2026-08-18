From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] doujinshi-dl: 0.5.25 -> 2.1.0
Date: Tue, 18 Aug 2026 19:12:43 +0000
Message-ID: <554025.patch.e22c24c3bac9@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/e22c24c3bac972e1da80da938786b949903aa52d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/RicterZ/doujinshi-dl/releases/tag/v2.0.9

Rename from nhentai
---
 pkgs/by-name/do/doujinshi-dl/package.nix | 46 +++++++++++++++
 pkgs/by-name/nh/nhentai/package.nix      | 71 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 47 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/do/doujinshi-dl/package.nix
 delete mode 100644 pkgs/by-name/nh/nhentai/package.nix

diff --git a/pkgs/by-name/do/doujinshi-dl/package.nix b/pkgs/by-name/do/doujinshi-dl/package.nix
new file mode 100644
index 000000000000..c7ab2c6e0d7f
--- /dev/null
+++ b/pkgs/by-name/do/doujinshi-dl/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "nhentai";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "RicterZ";
+    repo = "doujinshi-dl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h/7uJThrGA4MEksHVHqAoToYgaYrFOLJd30mXP83Sfg=";
+  };
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    chardet
+    httpx
+    iso8601
+    requests
+    soupsieve
+    tabulate
+    urllib3
+  ];
+
+  # Project has no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "doujinshi_dl" ];
+
+  meta = {
+    description = "CLI tool for downloading doujinshi from adult site(s)";
+    homepage = "https://github.com/RicterZ/doujinshi-dl";
+    changelog = "https://github.com/RicterZ/doujinshi-dl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "nhentai";
+  };
+})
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1d272a3d725b..eecfd0db262e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1872,6 +1872,7 @@ mapAliases {
   nginxQuic = throw "'nginxQuic' has been removed. QUIC support is now available in the default nginx builds.";
   ngn-k = throw "'ngn-k' doesn't build with glibc 2.44 and upstream claims that the implementation is no longer supported"; # Added 2026-09-03
   ngrid = throw "'ngrid' has been removed as it has been unmaintained upstream and broken"; # Added 2025-11-15
+  nhentai = warnAlias "'nhentai' has been renamed to 'doujinshi-dl'" pkgs.doujinshi-dl; # Added 2026-08-27
   nightfox-gtk-theme = throw "'nightfox-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   nim1 = throw "'nim1' has reached EOL, please use 'nim'"; # Added 2026-03-06
   nim-unwrapped-1 = throw "'nim-unwrapped-1' has reached EOL, please use 'nim-unwrapped'"; # Added 2026-03-06
