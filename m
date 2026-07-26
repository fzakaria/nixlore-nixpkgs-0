From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-jobspy: rename from jobspy, fix build
Date: Sun, 26 Jul 2026 23:10:09 +0000
Message-ID: <546112.patch.794f141c5c84@nixpkgs.nixlore.dev>
In-Reply-To: <546112@nixpkgs.nixlore.dev>
References: <546112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546112/commits/794f141c5c84e3b1efb18880c04d4657d81cc25d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Metadata checkhook failure fix.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/jobspy/default.nix         | 59 ------------------
 .../python-modules/python-jobspy/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 63 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/development/python-modules/jobspy/default.nix
 create mode 100644 pkgs/development/python-modules/python-jobspy/default.nix

diff --git a/pkgs/development/python-modules/jobspy/default.nix b/pkgs/development/python-modules/jobspy/default.nix
deleted file mode 100644
index 09809dfa817a..000000000000
--- a/pkgs/development/python-modules/jobspy/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  numpy,
-  pandas,
-  pydantic,
-  regex,
-  requests,
-  markdownify,
-  tls-client,
-  beautifulsoup4,
-}:
-
-buildPythonPackage rec {
-  pname = "jobspy";
-  version = "1.1.82";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Bunsly";
-    repo = "JobSpy";
-    tag = version;
-    hash = "sha256-iLtUIM7QBIl6UAcb1RvKt2uw5gHEIQXuo4z/OQu86wM=";
-  };
-
-  pythonRelaxDeps = [
-    "numpy"
-    "markdownify"
-    "regex"
-  ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    numpy
-    pandas
-    pydantic
-    regex
-    requests
-    markdownify
-    tls-client
-    beautifulsoup4
-  ];
-
-  pythonImportsCheck = [ "jobspy" ];
-
-  # no package tests because they all require networking/polling
-
-  meta = {
-    description = "Jobs scraper library for job sites";
-    downloadPage = "https://github.com/Bunsly/JobSpy";
-    homepage = "https://github.com/Bunsly/JobSpy";
-    changelog = "https://github.com/Bunsly/JobSpy/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-jobspy/default.nix b/pkgs/development/python-modules/python-jobspy/default.nix
new file mode 100644
index 000000000000..980f66b03c22
--- /dev/null
+++ b/pkgs/development/python-modules/python-jobspy/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  numpy,
+  pandas,
+  pydantic,
+  regex,
+  requests,
+  markdownify,
+  tls-client,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "python-jobspy";
+  version = "1.1.82";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Bunsly";
+    repo = "JobSpy";
+    tag = version;
+    hash = "sha256-iLtUIM7QBIl6UAcb1RvKt2uw5gHEIQXuo4z/OQu86wM=";
+  };
+
+  pythonRelaxDeps = [
+    "numpy"
+    "pandas"
+    "markdownify"
+    "regex"
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    numpy
+    pandas
+    pydantic
+    regex
+    requests
+    markdownify
+    tls-client
+    beautifulsoup4
+  ];
+
+  pythonImportsCheck = [ "jobspy" ];
+
+  # no package tests because they all require networking/polling
+
+  meta = {
+    description = "Jobs scraper library for job sites";
+    downloadPage = "https://github.com/Bunsly/JobSpy";
+    homepage = "https://github.com/Bunsly/JobSpy";
+    changelog = "https://github.com/Bunsly/JobSpy/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1a01040d400f..1b36c48857c2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -318,6 +318,7 @@ mapAliases {
   jfx-bridge = throw "'jfx-bridge' has been removed as it was unmaintained upstream"; # Added 2026-04-05
   jinja2_pluralize = throw "'jinja2_pluralize' has been renamed to/replaced by 'jinja2-pluralize'"; # Converted to throw 2025-10-29
   jinja2_time = throw "'jinja2_time' has been renamed to/replaced by 'jinja2-time'"; # Converted to throw 2025-10-29
+  jobspy = warnAlias "'jobspy' has been renamed to 'python-jobspy'" python-jobspy; # Added 2026-07-26
   JPype1 = throw "'JPype1' has been renamed to/replaced by 'jpype1'"; # Converted to throw 2025-10-29
   jsonfield = throw "'jsonfield' has been removed as it was broken and deprecated upstream. Consider using Django's native `JSONField` instead."; # Added 2025-11-08
   jsonpath_rw = throw "'jsonpath_rw' has been renamed to/replaced by 'jsonpath-rw'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b5a87b09493..094efe2b65b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8444,8 +8444,6 @@ self: super: with self; {
 
   joblib = callPackage ../development/python-modules/joblib { };
 
-  jobspy = callPackage ../development/python-modules/jobspy { };
-
   johnnycanencrypt = callPackage ../development/python-modules/johnnycanencrypt { };
 
   josepy = callPackage ../development/python-modules/josepy { };
@@ -16548,6 +16546,8 @@ self: super: with self; {
 
   python-jenkins = callPackage ../development/python-modules/python-jenkins { };
 
+  python-jobspy = callPackage ../development/python-modules/python-jobspy { };
+
   python-join-api = callPackage ../development/python-modules/python-join-api { };
 
   python-jose = callPackage ../development/python-modules/python-jose { };
