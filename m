From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.ccxt: init at 4.5.92
Date: Thu, 09 Jul 2026 18:39:04 +0000
Message-ID: <540082.patch.840ff2d55d13@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/840ff2d55d13948e9a890fd7783c2a1671003955
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ccxt/default.nix           |  80 ++++++++++++
 pkgs/development/python-modules/ccxt/deps.nix | 121 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 203 insertions(+)
 create mode 100644 pkgs/development/python-modules/ccxt/default.nix
 create mode 100644 pkgs/development/python-modules/ccxt/deps.nix

diff --git a/pkgs/development/python-modules/ccxt/default.nix b/pkgs/development/python-modules/ccxt/default.nix
new file mode 100644
index 000000000000..532a590434fa
--- /dev/null
+++ b/pkgs/development/python-modules/ccxt/default.nix
@@ -0,0 +1,80 @@
+{
+  callPackage,
+  lib,
+  pythonOlder,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  cryptography,
+  typing-extensions,
+  zlib-ng,
+  uvloop,
+  orjson,
+  coincurve,
+  aiohappyeyeballs,
+  aiosignal,
+  attrs,
+  frozenlist,
+  propcache,
+  cffi,
+  pycparser,
+}:
+
+let
+  pinnedDeps = callPackage ./deps.nix { }; # https://github.com/NixOS/nixpkgs/blob/c7e10647eadb53b7cf3552a53e8bb33c8248c8c3/pkgs/by-name/README.md?plain=1#L187-L205
+in
+buildPythonPackage (finalAttrs: {
+  pname = "ccxt";
+  version = "4.5.92";
+  src = fetchFromGitHub {
+    owner = "ccxt";
+    repo = "ccxt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3sL6eIYrhMt7hk0IRRRPforDF7WwyKK6O+EZBp2OjqE=";
+  };
+  pyproject = true;
+  build-system = [ setuptools ];
+  passthru = { inherit pinnedDeps; };
+  dependencies = [
+    setuptools
+    pinnedDeps.certifi
+    pinnedDeps.requests
+    cryptography
+    typing-extensions
+    pinnedDeps.aiohttp
+    pinnedDeps.yarl
+    pinnedDeps.aiohttp-fast-zlib
+    zlib-ng
+    uvloop
+  ]
+  # https://github.com/ccxt/ccxt/blob/e6fd82900c9f2b71fa0fa7524d95dd788e2803fc/pyproject.toml#L68
+  ++ lib.optional (pythonOlder "3.15") orjson
+  ++ lib.optional (pythonOlder "3.14") coincurve
+  ++ [
+    aiohappyeyeballs
+    aiosignal
+    attrs
+    frozenlist
+    pinnedDeps.multidict
+    propcache
+    cffi
+    pycparser
+    pinnedDeps.charset-normalizer
+    pinnedDeps.idna
+    pinnedDeps.urllib3
+  ];
+  postPatch = ''
+    # https://github.com/ccxt/ccxt/blob/e6fd82900c9f2b71fa0fa7524d95dd788e2803fc/pyproject.toml#L88-L90
+    # too many transitive usages to override
+    substituteInPlace pyproject.toml \
+      --replace-fail '"cffi==2.0.0"' '"cffi"' \
+      --replace-fail '"pycparser==3.0"' '"pycparser"'
+  '';
+  meta = {
+    description = "A unified trading API with more than 100 crypto exchanges and prediction markets in JavaScript / TypeScript / Python / C# / PHP / Go / Java / Rust";
+    homepage = "https://ccxt.com";
+    changelog = "https://github.com/ccxt/ccxt/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/development/python-modules/ccxt/deps.nix b/pkgs/development/python-modules/ccxt/deps.nix
new file mode 100644
index 000000000000..d436718f77a2
--- /dev/null
+++ b/pkgs/development/python-modules/ccxt/deps.nix
@@ -0,0 +1,121 @@
+{
+  fetchFromGitHub,
+  certifi,
+  requests,
+  aiohttp,
+  aiodns,
+  pycares,
+  yarl,
+  aiohttp-fast-zlib,
+  multidict,
+  coverage,
+  charset-normalizer,
+  setuptools,
+  idna,
+  urllib3,
+}:
+
+# https://github.com/ccxt/ccxt/pull/29093
+# rerun `nix why-depends --derivation .#python3Packages.{ccxt,<drv>}` until no match
+let
+  certifi' = certifi.overridePythonAttrs rec {
+    # https://github.com/NixOS/nixpkgs/pull/554025/changes/f64b15a4f03d3c7715f713934fd91d3d776daa75
+    version = "2026.07.22";
+    src = fetchFromGitHub {
+      owner = "certifi";
+      repo = "python-certifi";
+      tag = version;
+      hash = "sha256-euVWKJiFsx7F8YRMgRrrHswBmDBmrV/guiuvqtSUnSs=";
+    };
+  };
+  aiohttp' = (
+    aiohttp.override {
+      multidict = multidict';
+      yarl = yarl';
+      aiodns = aiodns.override {
+        pycares = pycares.override { idna = idna'; };
+      };
+    }
+  );
+  yarl' = yarl.override {
+    multidict = multidict';
+    idna = idna';
+  };
+  multidict' = multidict.overridePythonAttrs rec {
+    version = "6.9.1";
+    src = fetchFromGitHub {
+      owner = "aio-libs";
+      repo = "multidict";
+      tag = "v${version}";
+      hash = "sha256-Xe8n3Y8x5fOS+xme5pKJuiiU6y+oXosZLoEA1Rkp+Qw=";
+    };
+    # https://github.com/aio-libs/multidict/commit/ecc83e16512ff380b784294bdddaca169b47b1a4
+    # or just remove `python -m coverage` like https://github.com/NixOS/nixpkgs/blob/6efd49fd338b7c7947843d5635620d99d017a9b5/pkgs/development/python-modules/typer/default.nix#L36
+    nativeCheckInputs = [ coverage ];
+  };
+  charset-normalizer' =
+    (charset-normalizer.override {
+      setuptools = setuptools.overridePythonAttrs rec {
+        # https://github.com/jawah/charset_normalizer/blob/b66f922bfbdbdd9dd46af18a8964d4fb888756d4/pyproject.toml#L2
+        version = "82.0.1";
+        src = fetchFromGitHub {
+          owner = "pypa";
+          repo = "setuptools";
+          tag = "v${version}";
+          hash = "sha256-M4fB+R4UNla2VlcWNhfDLvExQMpjLkPkgVsU4vg6ImU=";
+        };
+      };
+    }).overridePythonAttrs # https://github.com/NixOS/nixpkgs/issues/370936#issuecomment-6699941196
+      (
+        final: prev: {
+          # https://github.com/NixOS/nixpkgs/pull/541370/changes/59e6f2bdee0589aa705fa9584a5b81ad0c6cc864
+          version = "3.4.7";
+          src = fetchFromGitHub {
+            owner = "jawah";
+            repo = "charset_normalizer";
+            tag = final.version;
+            hash = "sha256-dOdJ4f98smCYdskp3BwtQG6aOyK+2a73+x580FKRWDk=";
+          };
+          postPatch = (prev.postPatch or "") + ''
+            substituteInPlace _mypyc_hook/backend.py \
+              --replace-fail "mypy>=1.4.1,<=1.20" "mypy"
+          '';
+        }
+      );
+  idna' = idna.overridePythonAttrs rec {
+    # https://github.com/NixOS/nixpkgs/pull/531987/changes/71bf5cc8cb35b23e1bc393533a5177898fabbfbd
+    version = "3.18";
+    src = fetchFromGitHub {
+      owner = "kjd";
+      repo = "idna";
+      tag = "v${version}";
+      hash = "sha256-9nLy/9PNuLSQJsf4Jes0uN695+LGjz2LXlfiZxxvGV4=";
+    };
+  };
+  urllib3' = urllib3.overridePythonAttrs rec {
+    version = "2.8.0";
+    src = fetchFromGitHub {
+      owner = "urllib3";
+      repo = "urllib3";
+      tag = version;
+      hash = "sha256-/EABIEAZDr5936K5Utjlx0nsGHWsHoimqC6dGDuOJAo=";
+    };
+    postPatch = ""; # https://github.com/NixOS/nixpkgs/pull/523660
+  };
+in
+{
+  certifi = certifi';
+  requests = requests.override {
+    idna = idna';
+    urllib3 = urllib3';
+    certifi = certifi';
+    charset-normalizer = charset-normalizer';
+  };
+  aiohttp = aiohttp';
+  yarl = yarl';
+  aiohttp-fast-zlib = aiohttp-fast-zlib.override { aiohttp = aiohttp'; };
+  multidict = multidict';
+  charset-normalizer = charset-normalizer';
+  idna = idna';
+  urllib3 = urllib3';
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 695777cbabf0..5e615f3d8370 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3028,6 +3028,8 @@ self: super: with self; {
 
   cccolutils = callPackage ../development/python-modules/cccolutils { krb5-c = pkgs.krb5; };
 
+  ccxt = callPackage ../development/python-modules/ccxt { };
+
   cdcs = callPackage ../development/python-modules/cdcs { };
 
   cddlparser = callPackage ../development/python-modules/cddlparser { };
