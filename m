From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.dukpy: drop
Date: Sat, 21 Mar 2026 21:10:42 +0000
Message-ID: <502033.patch.12856d0170b9@nixpkgs.nixlore.dev>
In-Reply-To: <502033@nixpkgs.nixlore.dev>
References: <502033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502033/commits/12856d0170b94ce595b0ab129036105767b0a50d
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only consumer pyload-ng was removed
---
 .../python-modules/dukpy/default.nix          | 64 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/development/python-modules/dukpy/default.nix

diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
deleted file mode 100644
index 5e022acb209a..000000000000
--- a/pkgs/development/python-modules/dukpy/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildPythonPackage,
-  setuptools,
-  mutf8,
-  webassets,
-  pytestCheckHook,
-  mock,
-}:
-
-buildPythonPackage rec {
-  pname = "dukpy";
-  version = "0.5.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "amol-";
-    repo = "dukpy";
-    tag = version;
-    hash = "sha256-ZoBkCpilqPwDy0njwXqUIVgKt16jDCdnbDk7EfxzWOM=";
-  };
-
-  postPatch = ''
-    substituteInPlace tests/test_webassets_filter.py \
-      --replace-fail "class PyTestTemp" "class _Temp" \
-      --replace-fail "PyTestTemp" "Temp"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ mutf8 ];
-
-  optional-dependencies = {
-    webassets = [ webassets ];
-  };
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    mock
-  ]
-  ++ optional-dependencies.webassets;
-
-  disabledTests = [ "test_installer" ];
-
-  preCheck = ''
-    rm -r dukpy
-  '';
-
-  pythonImportsCheck = [ "dukpy" ];
-
-  meta = {
-    description = "Simple JavaScript interpreter for Python";
-    homepage = "https://github.com/amol-/dukpy";
-    changelog = "https://github.com/amol-/dukpy/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ruby0b ];
-    mainProgram = "dukpy";
-    # error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
-    # https://github.com/amol-/dukpy/issues/82
-    broken = stdenv.cc.isClang;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a02d28a98388..142794b1001f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -178,6 +178,7 @@ mapAliases {
   docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
   dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
+  dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
   easyeda2ato = throw "easyeda2ato as been removed in favor of atopile-easyda2kicad"; # added 2025-06-08
   EasyProcess = throw "'EasyProcess' has been renamed to/replaced by 'easyprocess'"; # Converted to throw 2025-10-29
   editdistance-s = throw "editdistance-s has been removed since it was added solely for the identity package, which has moved on to ukkonen"; # added 2025-08-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3dcd62aaa71..09a093a5f264 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4761,8 +4761,6 @@ self: super: with self; {
 
   dufte = callPackage ../development/python-modules/dufte { };
 
-  dukpy = callPackage ../development/python-modules/dukpy { };
-
   dulwich = callPackage ../development/python-modules/dulwich { inherit (pkgs) gnupg; };
 
   dunamai = callPackage ../development/python-modules/dunamai { };
