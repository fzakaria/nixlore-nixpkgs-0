From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.localstack-ext: drop
Date: Tue, 03 Nov 2026 16:28:24 +0000
Message-ID: <582741.patch.19778ac43cfc@nixpkgs.nixlore.dev>
In-Reply-To: <582741@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741/commits/19778ac43cfcfbb501f5720a23912520283e5f07
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/localstack-ext/default.nix | 83 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/development/python-modules/localstack-ext/default.nix

diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
deleted file mode 100644
index 993a08d947be..000000000000
--- a/pkgs/development/python-modules/localstack-ext/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  setuptools-scm,
-  click,
-  dill,
-  dnslib,
-  dnspython,
-  plux,
-  pyaes,
-  pyjwt,
-  pyotp,
-  python-dateutil,
-  python-jose,
-  pyyaml,
-  requests,
-  rich,
-  tabulate,
-  semver,
-
-  # use for testing promoted localstack
-  pkgs,
-}:
-
-buildPythonPackage rec {
-  pname = "localstack-ext";
-  version = "4.14.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "localstack_ext";
-    inherit version;
-    hash = "sha256-JTHK4YavQyp78tYloZvZ5er6w6U4wGGHDfgL345nNiY=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  pythonRemoveDeps = [
-    # Avoid circular dependency
-    "localstack"
-    "build"
-  ];
-
-  dependencies = [
-    click
-    dill
-    dnslib
-    dnspython
-    plux
-    pyaes
-    pyjwt
-    pyotp
-    python-dateutil
-    python-jose
-    pyyaml
-    requests
-    rich
-    tabulate
-    semver
-  ]
-  ++ python-jose.optional-dependencies.cryptography;
-
-  pythonImportsCheck = [ "localstack" ];
-
-  # No tests in repo
-  doCheck = false;
-
-  passthru.tests = {
-    inherit (pkgs) localstack;
-  };
-
-  meta = {
-    description = "Extensions for LocalStack";
-    homepage = "https://github.com/localstack/localstack";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 465c6da761ca..02043bdd6286 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -406,6 +406,7 @@ mapAliases {
   llamaindex-py-client = throw "'llamaindex-pyclient' has been removed as it was removed from upstream"; # Added 2026-04-03
   llfuse = throw "'llfuse' hase been removed, as it depends on fuse2, and is no longer developed. Please use 'mfusepy' instead"; # Added 2026-05-20
   lmcloud = throw "'lmcloud' has been renamed to/replaced by 'pylamarzocco'"; # Converted to throw 2025-10-29
+  localstack-ext = throw "'localstack-ext' has been removed as it was discontinued upstream"; # Added 2026-11-09
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
   lsprotocol_2025 = lsprotocol; # added 2026-01-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c43c11c3ece..7adea4fe45d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10312,8 +10312,6 @@ self: super: with self; {
 
   localstack-client = callPackage ../development/python-modules/localstack-client { };
 
-  localstack-ext = callPackage ../development/python-modules/localstack-ext { };
-
   localzone = callPackage ../development/python-modules/localzone { };
 
   locate = callPackage ../development/python-modules/locate { };
