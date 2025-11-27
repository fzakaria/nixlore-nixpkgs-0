From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/43] python3Packages.xbox-webapi: drop
Date: Thu, 27 Nov 2025 00:22:09 +0000
Message-ID: <465435.patch.2f6f9d63f297@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/2f6f9d63f297bfebd2b565b314845887d177d31f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xbox-webapi/default.nix    | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/xbox-webapi/default.nix

diff --git a/pkgs/development/python-modules/xbox-webapi/default.nix b/pkgs/development/python-modules/xbox-webapi/default.nix
deleted file mode 100644
index 53932099f0dc..000000000000
--- a/pkgs/development/python-modules/xbox-webapi/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-  setuptools,
-  appdirs,
-  ecdsa,
-  httpx,
-  ms-cv,
-  pydantic,
-  pytest-asyncio_0,
-  pytestCheckHook,
-  respx,
-}:
-
-buildPythonPackage rec {
-  pname = "xbox-webapi";
-  version = "2.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "OpenXbox";
-    repo = "xbox-webapi-python";
-    rev = "v${version}";
-    hash = "sha256-9A3gdSlRjBCx5fBW+jkaSWsFuGieXQKvbEbZzGzLf94=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    appdirs
-    ecdsa
-    httpx
-    ms-cv
-    pydantic
-  ];
-
-  nativeCheckInputs = [
-    pytest-asyncio_0
-    pytestCheckHook
-    respx
-  ];
-
-  # https://github.com/OpenXbox/xbox-webapi-python/issues/114
-  disabledTests = [ "test_import" ];
-
-  meta = with lib; {
-    changelog = "https://github.com/OpenXbox/xbox-webapi-python/blob/${src.rev}/CHANGELOG.md";
-    description = "Library to authenticate with Windows Live/Xbox Live and use their API";
-    homepage = "https://github.com/OpenXbox/xbox-webapi-python";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 321d01c9ba12..8b5e09cf80f6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -504,6 +504,7 @@ mapAliases {
   wxPython_4_2 = throw "'wxPython_4_2' has been renamed to/replaced by 'wxpython'"; # Converted to throw 2025-10-29
   x11_hash = throw "'x11_hash' has been renamed to/replaced by 'x11-hash'"; # Converted to throw 2025-10-29
   xapp = throw "'xapp' has been renamed to/replaced by 'python-xapp'"; # Converted to throw 2025-10-29
+  xbox-webapi = throw "xbox-webapi was removed because Home Assistant switched to python-xbox"; # added 2025-12-03
   XlsxWriter = throw "'XlsxWriter' has been renamed to/replaced by 'xlsxwriter'"; # Converted to throw 2025-10-29
   Yapsy = throw "'Yapsy' has been renamed to/replaced by 'yapsy'"; # Converted to throw 2025-10-29
   z3 = throw "'z3' has been renamed to/replaced by 'z3-solver'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1f817c5cfa0..aede3c4a560a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20595,8 +20595,6 @@ self: super: with self; {
 
   xattr = callPackage ../development/python-modules/xattr { };
 
-  xbox-webapi = callPackage ../development/python-modules/xbox-webapi { };
-
   xboxapi = callPackage ../development/python-modules/xboxapi { };
 
   xcaplib = callPackage ../development/python-modules/xcaplib { };
