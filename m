From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nslookup: rename from pynslookup
Date: Mon, 10 Aug 2026 07:36:30 +0000
Message-ID: <551031.patch.7370e7bb95e0@nixpkgs.nixlore.dev>
In-Reply-To: <551031@nixpkgs.nixlore.dev>
References: <551031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551031/commits/7370e7bb95e0f6572254fca7b278c7874c335610
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nslookup/default.nix       | 37 +++++++++++++++++++
 .../python-modules/pynslookup/default.nix     | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 40 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/development/python-modules/nslookup/default.nix
 delete mode 100644 pkgs/development/python-modules/pynslookup/default.nix

diff --git a/pkgs/development/python-modules/nslookup/default.nix b/pkgs/development/python-modules/nslookup/default.nix
new file mode 100644
index 000000000000..ea2262922820
--- /dev/null
+++ b/pkgs/development/python-modules/nslookup/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dnspython,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nslookup";
+  version = "1.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wesinator";
+    repo = "pynslookup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GdI5Jg/+HjdtbzpLa28z/ZUGPJL9vEbJ+Jd4HP4pQCY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ dnspython ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "nslookup" ];
+
+  meta = {
+    description = "Module to do DNS lookups";
+    homepage = "https://github.com/wesinator/pynslookup";
+    changelog = "https://github.com/wesinator/pynslookup/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/development/python-modules/pynslookup/default.nix b/pkgs/development/python-modules/pynslookup/default.nix
deleted file mode 100644
index e3c37b0315d1..000000000000
--- a/pkgs/development/python-modules/pynslookup/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  dnspython,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "pynslookup";
-  version = "1.9.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "wesinator";
-    repo = "pynslookup";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GdI5Jg/+HjdtbzpLa28z/ZUGPJL9vEbJ+Jd4HP4pQCY=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ dnspython ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "nslookup" ];
-
-  meta = {
-    description = "Module to do DNS lookups";
-    homepage = "https://github.com/wesinator/pynslookup";
-    changelog = "https://github.com/wesinator/pynslookup/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 27bdc7782dfa..2304afe1375c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -510,6 +510,7 @@ mapAliases {
   pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
   pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
   pynotifier = py-notifier; # Added 2026-07-27
+  pynslookup = throw "'pynslookup' has been renamed to 'nslookup'"; # Added 2026-08-10
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
   pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d65a5f79f723..00f633515e62 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11932,6 +11932,8 @@ self: super: with self; {
 
   nskeyedunarchiver = callPackage ../development/python-modules/nskeyedunarchiver { };
 
+  nslookup = callPackage ../development/python-modules/nslookup { };
+
   nsw-fuel-api-client = callPackage ../development/python-modules/nsw-fuel-api-client { };
 
   nsz = callPackage ../development/python-modules/nsz { };
@@ -15281,8 +15283,6 @@ self: super: with self; {
 
   pynrrd = callPackage ../development/python-modules/pynrrd { };
 
-  pynslookup = callPackage ../development/python-modules/pynslookup { };
-
   pynuki = callPackage ../development/python-modules/pynuki { };
 
   pynut2 = callPackage ../development/python-modules/pynut2 { };
