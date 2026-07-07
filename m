From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bilibili-api-python: drop, source unavailable
Date: Tue, 07 Jul 2026 14:31:59 +0000
Message-ID: <539286.patch.91a4f75f2035@nixpkgs.nixlore.dev>
In-Reply-To: <539286@nixpkgs.nixlore.dev>
References: <539286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539286/commits/91a4f75f2035596a994cd4eada616129d86cc3e5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bilibili-api-python/default.nix           | 79 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 81 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bilibili-api-python/default.nix

diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
deleted file mode 100644
index e5560e774213..000000000000
--- a/pkgs/development/python-modules/bilibili-api-python/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  aiohttp,
-  apscheduler,
-  beautifulsoup4,
-  brotli,
-  buildPythonPackage,
-  colorama,
-  fetchPypi,
-  httpx,
-  lib,
-  lxml,
-  pillow,
-  pycryptodomex,
-  pyjwt,
-  pyyaml,
-  qrcode,
-  qrcode-terminal,
-  rsa,
-  setuptools,
-  setuptools-scm,
-  tqdm,
-  yarl,
-}:
-
-buildPythonPackage rec {
-  pname = "bilibili-api-python";
-  version = "17.4.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "bilibili_api_python";
-    inherit version;
-    hash = "sha256-Ww8WRoz7s+6AHH18yXD5CCJS9nWMbYxIxdjaxCI1y2I=";
-  };
-
-  # The upstream uses requirements.txt, which overly strict version constraints.
-  pythonRelaxDeps = [
-    "beautifulsoup4"
-    "lxml"
-    "pillow"
-  ];
-
-  build-system = [
-    setuptools-scm
-    setuptools
-  ];
-
-  dependencies = [
-    aiohttp
-    beautifulsoup4
-    colorama
-    lxml
-    pyyaml
-    brotli
-    httpx
-    qrcode
-    apscheduler
-    rsa
-    pillow
-    tqdm
-    yarl
-    pycryptodomex
-    pyjwt
-    qrcode-terminal
-  ];
-
-  # tests require network
-  doCheck = false;
-
-  pythonImportsCheck = [ "bilibili_api" ];
-
-  meta = {
-    changelog = "https://github.com/Nemo2011/bilibili-api/releases/tag/${version}";
-    description = "Python module providing convenient integration for various Bilibili API along with some additional common features";
-    homepage = "https://nemo2011.github.io/bilibili-api";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ moraxyc ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 818cd202a9c9..2168a1f5bf78 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -116,6 +116,7 @@ mapAliases {
   beets-stable = lib.warn "beets-stable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16
   beets-unstable = lib.warn "beets-unstable was aliased to beets, since upstream releases are frequent nowadays" self.beets; # added 2025-10-16
   betterproto-fw = throw "'betterproto-fw' has been removed as it is not longer required by fireworks-ai"; # Added 2026-06-09
+  bilibili-api-python = throw "'bilibili-api-python' was removed because its source is unavailable"; # added 2026-07-07
   bimmer-connected = throw "'bimmer-connected' was removed because BMW started blocking third parties"; # added 2026-03-30
   bip_utils = throw "'bip_utils' has been renamed to/replaced by 'bip-utils'"; # Converted to throw 2025-10-29
   bjoern = throw "'bjoern' has been removed, as the upstream repository was unmaintained and it was using libraries with severe security issues."; # Added 2025-09-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dac84bd97981..5ebecb4e6a12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2375,8 +2375,6 @@ self: super: with self; {
 
   biliass = callPackage ../development/python-modules/biliass { };
 
-  bilibili-api-python = callPackage ../development/python-modules/bilibili-api-python { };
-
   billiard = callPackage ../development/python-modules/billiard { };
 
   binance-connector = callPackage ../development/python-modules/binance-connector { };
