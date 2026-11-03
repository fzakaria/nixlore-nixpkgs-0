From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cypherpunkpay: drop
Date: Tue, 03 Nov 2026 02:07:03 +0000
Message-ID: <582516.patch.ae6dd0b82202@nixpkgs.nixlore.dev>
In-Reply-To: <582516@nixpkgs.nixlore.dev>
References: <582516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582516/commits/ae6dd0b82202250219a9167a17d75517e119312b
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream repository](https://github.com/CypherpunkPay/CypherpunkPay)
has not been updated in excess of four-years and the package is using
at least one unmaintained (upstream) python package.

The [listed project website](https://cypherpunkpay.org/) no longer
points to the project website based on a review at the Internet Archive.
---
 .../python-modules/cypherpunkpay/default.nix  | 121 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 123 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cypherpunkpay/default.nix

diff --git a/pkgs/development/python-modules/cypherpunkpay/default.nix b/pkgs/development/python-modules/cypherpunkpay/default.nix
deleted file mode 100644
index d094ead30410..000000000000
--- a/pkgs/development/python-modules/cypherpunkpay/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  apscheduler,
-  bitstring,
-  cffi,
-  ecdsa,
-  monero,
-  pypng,
-  pyqrcode,
-  pyramid,
-  pyramid-jinja2,
-  pysocks,
-  pytz,
-  requests,
-  tzlocal,
-  waitress,
-  yoyo-migrations,
-
-  # tests
-  pytestCheckHook,
-  webtest,
-}:
-
-buildPythonPackage rec {
-  pname = "cypherpunkpay";
-  version = "1.0.16";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "CypherpunkPay";
-    repo = "CypherpunkPay";
-    tag = "v${version}";
-    hash = "sha256-X0DB0PVwR0gRnt3jixFzglWAOPKBMvqTOG6pK6OJ03w=";
-  };
-
-  pythonRelaxDeps = [
-    "bitstring"
-    "cffi"
-    "ecdsa"
-    "pypng"
-    "tzlocal"
-    "yoyo-migrations"
-    "waitress"
-  ];
-
-  build-system = [
-    poetry-core
-  ];
-
-  dependencies = [
-    apscheduler
-    bitstring
-    cffi
-    ecdsa
-    monero
-    pypng
-    pyqrcode
-    pyramid
-    pyramid-jinja2
-    pysocks
-    pytz
-    requests
-    tzlocal
-    waitress
-    yoyo-migrations
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    webtest
-  ];
-
-  pytestFlags = [
-    "-Wignore::DeprecationWarning"
-    "-Wignore::UserWarning"
-  ];
-
-  disabledTestPaths = [
-    # performance test
-    "tests/unit/tools/pbkdf2_test.py"
-    # tests require network connection
-    "tests/network/explorers/bitcoin"
-    "tests/network/monero/monero_address_transactions_db_test.py"
-    "tests/network/net/http_client"
-    "tests/network/prices"
-    # tests require bitcoind running
-    "tests/network/full_node_clients"
-    # tests require lnd running
-    "tests/network/ln"
-    # tests require tor running
-    "tests/network/monero/monero_test.py"
-    "tests/network/net/tor_client"
-    "tests/network/usecases/calc_monero_address_credits_uc_test.py"
-    "tests/network/usecases/fetch_monero_txs_from_open_node_uc_test.py"
-    # tests require the full environment running
-    "tests/acceptance/views"
-    "tests/acceptance/views_admin"
-    "tests/acceptance/views_donations"
-    "tests/acceptance/views_dummystore"
-  ];
-
-  pythonImportsCheck = [ "cypherpunkpay" ];
-
-  meta = {
-    description = "Modern self-hosted software for accepting Bitcoin";
-    homepage = "https://github.com/CypherpunkPay/CypherpunkPay";
-    changelog = "https://github.com/CypherpunkPay/CypherpunkPay/releases/tag/v${version}";
-    license = with lib.licenses; [
-      mit # or
-      unlicense
-    ];
-    maintainers = with lib.maintainers; [ prusnak ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 232937baa57f..f64c553ae8b9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -180,6 +180,7 @@ mapAliases {
   crontab = throw "'crontab' has been removed, migrate to either 'python-crontab' or 'parse-crontab'"; # Added 2026-08-25
   cx_Freeze = throw "'cx_Freeze' has been renamed to/replaced by 'cx-freeze'"; # Converted to throw 2025-10-29
   cx_oracle = throw "'cx_oracle' has been renamed to/replaced by 'cx-oracle'"; # Converted to throw 2025-10-29
+  cypherpunkpay = throw "'cypherpunkpay' was removed because it is abandoned upstream"; # added 2026-11-03
   dalle-mini = throw "'dalle-mini' has been removed due to lack of upstream maintenance"; # added 2026-02-26
   dask-yarn = throw "'dask-yarn' has been removed due to lack of upstream maintenance"; # added 2026-07-06
   databricks-cli = throw "'databricks-cli' has been removed from the Python package set. Use 'pkgs.databricks-cli' instead."; # Added 2026-09-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ec42e7b262a..07a7b59c5075 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4017,8 +4017,6 @@ self: super: with self; {
 
   cypari2 = callPackage ../development/python-modules/cypari2 { };
 
-  cypherpunkpay = callPackage ../development/python-modules/cypherpunkpay { };
-
   cyrtranslit = callPackage ../development/python-modules/cyrtranslit { };
 
   cyscale = callPackage ../development/python-modules/cyscale { };
