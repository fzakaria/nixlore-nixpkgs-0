From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-dns: drop
Date: Mon, 23 Mar 2026 14:30:22 +0000
Message-ID: <502668.patch.00dd82048298@nixpkgs.nixlore.dev>
In-Reply-To: <502668@nixpkgs.nixlore.dev>
References: <502668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502668/commits/00dd8204829865ad670cdd6ea12351445472db55
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

async-dns has seen no upstream activity since April 2024 [1] and is
broken with Python 3.14 [2].

[1] https://github.com/gera2ld/async_dns
[2] https://hydra.nixos.org/build/324304928/nixlog/2
---
 .../python-modules/async-dns/default.nix      | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/async-dns/default.nix

diff --git a/pkgs/development/python-modules/async-dns/default.nix b/pkgs/development/python-modules/async-dns/default.nix
deleted file mode 100644
index a6a389931953..000000000000
--- a/pkgs/development/python-modules/async-dns/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  python,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage rec {
-  pname = "async-dns";
-  version = "2.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "gera2ld";
-    repo = "async_dns";
-    tag = "v${version}";
-    hash = "sha256-jjfJBqTGX+lM9lwNA4TKmlNC1efuCBUMPm3Gf3eHx24=";
-  };
-
-  build-system = [ poetry-core ];
-
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    # Test needs network access
-    rm -r tests/resolver
-    ${python.interpreter} -m unittest
-
-    runHook postCheck
-  '';
-
-  pythonImportsCheck = [ "async_dns" ];
-
-  meta = {
-    description = "Python DNS library";
-    homepage = "https://github.com/gera2ld/async_dns";
-    changelog = "https://github.com/gera2ld/async_dns/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9d6d8c94d790..28e5ef637dd6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -89,6 +89,7 @@ mapAliases {
   argon2_cffi = throw "'argon2_cffi' has been renamed to/replaced by 'argon2-cffi'"; # Converted to throw 2025-10-29
   astropy-extension-helpers = extension-helpers; # Added 2025-10-15
   asyauth-bad = throw "'asyauth-bad' has been renamed to/replaced by 'badauth'"; # added 2025-11-06
+  async-dns = throw "'async-dns' has been removed as it was unmaintained upstream"; # Added 2026-03-23
   async_generator = throw "'async_generator' has been renamed to/replaced by 'async-generator'"; # Converted to throw 2025-10-29
   async_stagger = throw "'async_stagger' has been renamed to/replaced by 'async-stagger'"; # Converted to throw 2025-10-29
   asyncio-nats-client = throw "'asyncio-nats-client' has been renamed to/replaced by 'nats-py'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a4082c251b0..9d0e4f1e9cf2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1108,8 +1108,6 @@ self: super: with self; {
 
   async-cache = callPackage ../development/python-modules/async-cache { };
 
-  async-dns = callPackage ../development/python-modules/async-dns { };
-
   async-generator = callPackage ../development/python-modules/async-generator { };
 
   async-interrupt = callPackage ../development/python-modules/async-interrupt { };
