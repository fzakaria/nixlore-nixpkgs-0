From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.py-key-value-shared-test: remove
Date: Mon, 17 Aug 2026 23:15:16 +0000
Message-ID: <553746.patch.300ae5fe2eb3@nixpkgs.nixlore.dev>
In-Reply-To: <553746@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746/commits/300ae5fe2eb3af7830bac0b4a40b67773ede204f
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrated into py-key-value-aio 0.4.5.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../py-key-value-shared-test/default.nix      | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/py-key-value-shared-test/default.nix

diff --git a/pkgs/development/python-modules/py-key-value-shared-test/default.nix b/pkgs/development/python-modules/py-key-value-shared-test/default.nix
deleted file mode 100644
index be9c862e87c3..000000000000
--- a/pkgs/development/python-modules/py-key-value-shared-test/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  uv-build,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "py-key-value-shared-test";
-  version = "0.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "strawgate";
-    repo = "py-key-value";
-    tag = finalAttrs.version;
-    hash = "sha256-4ji+GzJTv1QnC5n/OaL9vR65j8BQmJsVGGnjjuulDiU=";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/key-value/key-value-shared-test";
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        "uv_build>=0.8.2,<0.9.0" \
-        "uv_build"
-  '';
-
-  build-system = [
-    uv-build
-  ];
-
-  pythonImportsCheck = [ "key_value.shared_test" ];
-
-  # No tests
-  doCheck = false;
-
-  meta = {
-    description = "Utils for key-value-shared";
-    homepage = "https://github.com/strawgate/py-key-value/tree/main/key-value/key-value-shared-test";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d38663315005..db9422a73550 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -492,6 +492,7 @@ mapAliases {
   py-deprecate = throw "'py-deprecate' has been renamed to/replaced by 'pydeprecate'"; # Converted to throw 2026-06-19
   py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   py-key-value-shared = throw "'py-key-value-shared' has been integrated into 'py-key-value-aio'; use 'py-key-value-aio' instead"; # Added 2026-08-17
+  py-key-value-shared-test = throw "'py-key-value-shared-test' has been integrated into 'py-key-value-aio'; use 'py-key-value-aio' instead"; # Added 2026-08-17
   py-multiaddr = multiaddr; # added 2026-06-27
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f4c32a53e9f..a8852629686a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14199,8 +14199,6 @@ self: super: with self; {
 
   py-key-value-aio = callPackage ../development/python-modules/py-key-value-aio { };
 
-  py-key-value-shared-test = callPackage ../development/python-modules/py-key-value-shared-test { };
-
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
 
   py-libzfs = callPackage ../development/python-modules/py-libzfs { };
