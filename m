From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.robotframework-tools: drop
Date: Mon, 19 Jan 2026 17:01:30 +0000
Message-ID: <481693.patch.ac3f5492dfe7@nixpkgs.nixlore.dev>
In-Reply-To: <481693@nixpkgs.nixlore.dev>
References: <481693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481693/commits/ac3f5492dfe75c55f4e19e7414d46861b120e293
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotframework-tools/default.nix          | 51 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/robotframework-tools/default.nix

diff --git a/pkgs/development/python-modules/robotframework-tools/default.nix b/pkgs/development/python-modules/robotframework-tools/default.nix
deleted file mode 100644
index 8bd613595a24..000000000000
--- a/pkgs/development/python-modules/robotframework-tools/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  robotframework,
-  moretools,
-  path,
-  six,
-  zetup,
-  modeled,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  version = "0.1rc4";
-  format = "setuptools";
-  pname = "robotframework-tools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0377ikajf6c3zcy3lc0kh4w9zmlqyplk2c2hb0yyc7h3jnfnya96";
-  };
-
-  nativeBuildInputs = [ zetup ];
-
-  propagatedBuildInputs = [
-    robotframework
-    moretools
-    path
-    six
-    modeled
-  ];
-
-  postPatch = ''
-    # Remove upstream's selfmade approach to collect the dependencies
-    # https://github.com/userzimmermann/robotframework-tools/issues/1
-    substituteInPlace setup.py --replace \
-      "setup_requires=SETUP_REQUIRES + (zfg.SETUP_REQUIRES or [])," ""
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
-  enabledTestPaths = [ "test" ];
-  pythonImportsCheck = [ "robottools" ];
-
-  meta = {
-    description = "Python Tools for Robot Framework and Test Libraries";
-    homepage = "https://github.com/userzimmermann/robotframework-tools";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 42dec1460948..4a2bca569e45 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -441,6 +441,7 @@ mapAliases {
   retry_decorator = throw "'retry_decorator' has been renamed to/replaced by 'retry-decorator'"; # Converted to throw 2025-10-29
   retworkx = throw "'retworkx' has been renamed to/replaced by 'rustworkx'"; # Converted to throw 2025-10-29
   rki-covid-parser = throw "rki-covid-parser has been removed because it is unmaintained and broken"; # added 2025-09-20
+  robotframework-tools = "'robotframework-tools' has been removed because it is unmaintained"; # Added 2026-01-19
   ROPGadget = throw "'ROPGadget' has been renamed to/replaced by 'ropgadget'"; # Converted to throw 2025-10-29
   rtslib = throw "'rtslib' has been renamed to/replaced by 'rtslib-fb'"; # Converted to throw 2025-10-29
   rtsp-to-webrtc = throw "rtsp-to-webrtc has been removed because it is unmaintained"; # added 2025-09-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23bf968e1134..7713e1583b7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16637,8 +16637,6 @@ self: super: with self; {
 
   robotframework-sshlibrary = callPackage ../development/python-modules/robotframework-sshlibrary { };
 
-  robotframework-tools = callPackage ../development/python-modules/robotframework-tools { };
-
   robotstatuschecker = callPackage ../development/python-modules/robotstatuschecker { };
 
   robotsuite = callPackage ../development/python-modules/robotsuite { };
