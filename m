From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.logassert: remove package
Date: Thu, 18 Sep 2025 10:31:09 +0000
Message-ID: <443998.patch.f50d14d41dbb@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/f50d14d41dbbfd75988b71eeab8be1658e05626a
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logassert/default.nix      | 46 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/logassert/default.nix

diff --git a/pkgs/development/python-modules/logassert/default.nix b/pkgs/development/python-modules/logassert/default.nix
deleted file mode 100644
index 780b3cdbfc9f..000000000000
--- a/pkgs/development/python-modules/logassert/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-  flake8,
-  structlog,
-}:
-
-buildPythonPackage rec {
-  pname = "logassert";
-  version = "8.6";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "facundobatista";
-    repo = "logassert";
-    tag = version;
-    hash = "sha256-dkBsR4FmiKjHzZc74Mt2cAffO7ZuIRnLOpFx60e9+so=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "logassert" ];
-
-  nativeCheckInputs = [
-    flake8
-    pytestCheckHook
-    structlog
-  ];
-
-  meta = {
-    description = "Simple Log Assertion mechanism for Python unittests";
-    homepage = "https://github.com/facundobatista/logassert";
-    changelog = "https://github.com/facundobatista/logassert/releases/tag/${src.tag}";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f2b42b983a2..091886be25bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8738,8 +8738,6 @@ self: super: with self; {
 
   log-symbols = callPackage ../development/python-modules/log-symbols { };
 
-  logassert = callPackage ../development/python-modules/logassert { };
-
   logbook = callPackage ../development/python-modules/logbook { };
 
   logfury = callPackage ../development/python-modules/logfury { };
