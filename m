From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ghidra-bridge: drop
Date: Sun, 05 Apr 2026 23:43:25 +0000
Message-ID: <507105.patch.af3057b2fe4e@nixpkgs.nixlore.dev>
In-Reply-To: <507105@nixpkgs.nixlore.dev>
References: <507105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507105/commits/af3057b2fe4e6be485cf5037795f5ef7a13b84db
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ghidra-bridge/default.nix  | 43 -------------------
 .../ghidra-bridge/no-invoke-git.patch         | 13 ------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ghidra-bridge/default.nix
 delete mode 100644 pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch

diff --git a/pkgs/development/python-modules/ghidra-bridge/default.nix b/pkgs/development/python-modules/ghidra-bridge/default.nix
deleted file mode 100644
index 2c50519da9bd..000000000000
--- a/pkgs/development/python-modules/ghidra-bridge/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  jfx-bridge,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "ghidra-bridge";
-  version = "1.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "justfoxing";
-    repo = "ghidra_bridge";
-    tag = version;
-    hash = "sha256-VcAl1tamsuHvZRtBP0+DCl2A9d7E6aoj2AbJhEcBNMM=";
-  };
-
-  patches = [ ./no-invoke-git.patch ];
-
-  postPatch = ''
-    substituteInPlace ./setup.py --subst-var-by version ${version}
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ jfx-bridge ];
-
-  # Tests require a running server instance
-  doCheck = false;
-
-  pythonImportsCheck = [ "ghidra_bridge" ];
-
-  meta = {
-    description = "Python bridge to Ghidra's Python scripting";
-    homepage = "https://github.com/justfoxing/ghidra_bridge";
-    changelog = "https://github.com/justfoxing/ghidra_bridge/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ scoder12 ];
-  };
-}
diff --git a/pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch b/pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch
deleted file mode 100644
index f82ebccde6ea..000000000000
--- a/pkgs/development/python-modules/ghidra-bridge/no-invoke-git.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 9a2abe0..75ce109 100644
---- a/setup.py
-+++ b/setup.py
-@@ -6,7 +6,7 @@ with open("README.md", "r") as fh:
- 
- # determine the version, then write it out into the bridge.py file
- version = (
--    subprocess.check_output("git describe --tags", shell=True).decode("utf-8").strip()
-+    "@version@"
- )
- # check if this is a non-tag release and remark it as a dev release
- if "-" in version:
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 070b98284fbf..4527c21e2e45 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -231,6 +231,7 @@ mapAliases {
   FormEncode = throw "'FormEncode' has been renamed to/replaced by 'formencode'"; # Converted to throw 2025-10-29
   garminconnect-ha = throw "'garminconnect-ha' has been renamed to/replaced by 'garminconnect'"; # Converted to throw 2025-10-29
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
+  ghidra-bridge = throw "'ghidra-bridge' has been removed as it was unmaintained upstream"; # Added 2026-04-05
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
   google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 145dd80ebfe5..0123a8767605 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6232,8 +6232,6 @@ self: super: with self; {
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
 
-  ghidra-bridge = callPackage ../development/python-modules/ghidra-bridge { };
-
   ghmap = callPackage ../development/python-modules/ghmap { };
 
   ghome-foyer-api = callPackage ../development/python-modules/ghome-foyer-api { };
