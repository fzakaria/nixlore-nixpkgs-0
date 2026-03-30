From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/76] python3Packages.bimmer-connected: drop
Date: Mon, 30 Mar 2026 05:27:03 +0000
Message-ID: <504899.patch.2a54c33ab515@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/2a54c33ab515e62b065e075e2a1a56a2485b8ad1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bimmer-connected/default.nix              | 82 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 84 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bimmer-connected/default.nix

diff --git a/pkgs/development/python-modules/bimmer-connected/default.nix b/pkgs/development/python-modules/bimmer-connected/default.nix
deleted file mode 100644
index 7ef9df343f09..000000000000
--- a/pkgs/development/python-modules/bimmer-connected/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pbr,
-  httpx,
-  pillow,
-  pycryptodome,
-  pyjwt,
-  pytest-asyncio,
-  pytestCheckHook,
-  python,
-  respx,
-  setuptools,
-  time-machine,
-  tzdata,
-}:
-
-buildPythonPackage rec {
-  pname = "bimmer-connected";
-  version = "0.17.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bimmerconnected";
-    repo = "bimmer_connected";
-    tag = version;
-    hash = "sha256-wNrUZepfkEFPvU3HWop9JAjCHlK3v+xTuAUIZ0P4YtA=";
-  };
-
-  build-system = [
-    pbr
-    setuptools
-  ];
-
-  env.PBR_VERSION = version;
-
-  dependencies = [
-    httpx
-    pycryptodome
-    pyjwt
-  ];
-
-  optional-dependencies = {
-    china = [ pillow ];
-  };
-
-  postInstall = ''
-    cp -R bimmer_connected/tests/responses $out/${python.sitePackages}/bimmer_connected/tests/
-  '';
-
-  nativeCheckInputs = [
-    pytest-asyncio
-    pytestCheckHook
-    respx
-    time-machine
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  disabledTests = [
-    # presumably regressed in pytest-asyncio 0.23.0
-    "test_get_remote_position_too_old"
-  ];
-
-  preCheck = ''
-    export TZDIR=${tzdata}/${python.sitePackages}/tzdata/zoneinfo
-    export PATH=$out/bin:$PATH
-  '';
-
-  pythonImportsCheck = [ "bimmer_connected" ];
-
-  meta = {
-    changelog = "https://github.com/bimmerconnected/bimmer_connected/releases/tag/${version}";
-    description = "Library to read data from the BMW Connected Drive portal";
-    mainProgram = "bimmerconnected";
-    homepage = "https://github.com/bimmerconnected/bimmer_connected";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    # https://github.com/bimmerconnected/bimmer_connected#library-not-working-anymore-due-to-changes-at-bmw-side
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3542ee3fb112..10b73bb70e85 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -106,6 +106,7 @@ mapAliases {
   beancount_docverif = throw "'beancount_docverif' has been renamed to/replaced by 'beancount-docverif'"; # Converted to throw 2025-10-29
   beets-stable = lib.warn "beets-stable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16
   beets-unstable = lib.warn "beets-unstable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16
+  bimmer-connected = throw "'bimmer-connected' was removed because BMW started blocking third parties"; # added 2026-03-30
   bip_utils = throw "'bip_utils' has been renamed to/replaced by 'bip-utils'"; # Converted to throw 2025-10-29
   bjoern = throw "'bjoern' has been removed, as the upstream repository was unmaintained and it was using libraries with severe security issues."; # Added 2025-09-01
   bkcharts = throw "'bkcharts' has been removed as the upstream repository was archived in 2018"; # added 2025-08-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d357716a026..65ac102be9a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2034,8 +2034,6 @@ self: super: with self; {
 
   billiard = callPackage ../development/python-modules/billiard { };
 
-  bimmer-connected = callPackage ../development/python-modules/bimmer-connected { };
-
   binance-connector = callPackage ../development/python-modules/binance-connector { };
 
   binary = callPackage ../development/python-modules/binary { };
