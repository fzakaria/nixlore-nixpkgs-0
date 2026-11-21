From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnsapi: drop
Date: Sat, 21 Nov 2026 08:35:38 +0000
Message-ID: <591208.patch.dc662f92a064@nixpkgs.nixlore.dev>
In-Reply-To: <591208@nixpkgs.nixlore.dev>
References: <591208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591208/commits/dc662f92a064cf8efb7e937713046cd0279a7e71
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnsapi/package.nix | 52 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/rn/rnsapi/package.nix

diff --git a/pkgs/by-name/rn/rnsapi/package.nix b/pkgs/by-name/rn/rnsapi/package.nix
deleted file mode 100644
index 29e2b040864e..000000000000
--- a/pkgs/by-name/rn/rnsapi/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "rnsapi";
-  version = "0-unstable-2026-07-09";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "attermann";
-    repo = "ReticulumAPI";
-    rev = "1f20cf5d2f00894389c864d1e018d771191a9809";
-    hash = "sha256-IB67sLjOlaiAI8089ODAUNZRahvhLuiOxdGZ+4B24IE=";
-  };
-
-  build-system = [
-    python3Packages.setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    aiohttp
-    cryptography
-    rns
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-aiohttp
-    pytest-asyncio
-    pytest-timeout
-  ];
-
-  pythonImportsCheck = [
-    "rnsapi"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "REST + WebSocket API daemon that exposes the full Reticulum Network Stack (RNS) service over HTTP(S) and WS(S)";
-    homepage = "https://github.com/attermann/ReticulumAPI";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ drupol ];
-    mainProgram = "rnsapid";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f5f523ff2baf..93f990b455ce 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2428,6 +2428,7 @@ mapAliases {
   rke2_1_33 = throw "'rke2_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-09-02
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
   rmfuse = throw "'rmfuse' has been removed from nixpkgs because it's not working with the upstream service anymore"; # Added 2026-11-08
+  rnsapi = throw "'rnsapi' has been removed as it is unmaintained upstream."; # Added 2026-11-21
   roam-research = throw "'roam-research' has been removed from nixpkgs due to lack of maintenance"; # Added 2026-08-14
   robo = throw "'robo' was removed due to lack of in-tree maintenance"; # Added 2026-10-18
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
