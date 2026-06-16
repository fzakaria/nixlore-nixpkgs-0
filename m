From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kafka-python-ng: drop
Date: Tue, 16 Jun 2026 20:39:57 +0000
Message-ID: <532459.patch.033ec2b2708a@nixpkgs.nixlore.dev>
In-Reply-To: <532459@nixpkgs.nixlore.dev>
References: <532459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532459/commits/033ec2b2708a5e35874dc8d2a2aaa1e66c38dbea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo was archived.
---
 .../kafka-python-ng/default.nix               | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/kafka-python-ng/default.nix

diff --git a/pkgs/development/python-modules/kafka-python-ng/default.nix b/pkgs/development/python-modules/kafka-python-ng/default.nix
deleted file mode 100644
index 9c6525ffd30b..000000000000
--- a/pkgs/development/python-modules/kafka-python-ng/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools-scm,
-  crc32c,
-  lz4,
-  python-snappy,
-  zstandard,
-  botocore,
-  pytest-mock,
-  pytestCheckHook,
-  xxhash,
-}:
-
-buildPythonPackage rec {
-  version = "2.2.3";
-  pname = "kafka-python-ng";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "wbarnha";
-    repo = "kafka-python-ng";
-    tag = "v${version}";
-    hash = "sha256-a2RFiBRh3S2YQBekpwEK74ow8bGlgWCGqSf2vcgYPYk=";
-  };
-
-  build-system = [ setuptools-scm ];
-
-  optional-dependencies = {
-    crc32c = [ crc32c ];
-    lz4 = [ lz4 ];
-    snappy = [ python-snappy ];
-    zstd = [ zstandard ];
-    boto = [ botocore ];
-  };
-
-  pythonImportsCheck = [ "kafka" ];
-
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-    xxhash
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  meta = {
-    changelog = "https://github.com/wbarnha/kafka-python-ng/releases/tag/v${version}";
-    description = "Pure Python client for Apache Kafka";
-    homepage = "https://github.com/wbarnha/kafka-python-ng";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3a399b0f4149..bfb8f85412b0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -301,6 +301,7 @@ mapAliases {
   jupyter_core = throw "'jupyter_core' has been renamed to/replaced by 'jupyter-core'"; # Converted to throw 2025-10-29
   jupyter_server = throw "'jupyter_server' has been renamed to/replaced by 'jupyter-server'"; # Converted to throw 2025-10-29
   jupyterlab_server = throw "'jupyterlab_server' has been renamed to/replaced by 'jupyterlab-server'"; # Converted to throw 2025-10-29
+  kafka-python-ng = throw "'kafka-python-ng' has been replaced by 'kafka-python'"; # added 2026-06-13
   Kajiki = throw "'Kajiki' has been renamed to/replaced by 'kajiki'"; # Converted to throw 2025-10-29
   keepkey-agent = throw "keepkey-agent has been removed because upstream dropped KeepKey support"; # Added 2026-03-11
   keepkey_agent = throw "keepkey-agent has been removed because upstream dropped KeepKey support"; # Added 2026-03-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b57c874c478..0122829a873a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8344,8 +8344,6 @@ self: super: with self; {
 
   kafka-python = callPackage ../development/python-modules/kafka-python { };
 
-  kafka-python-ng = callPackage ../development/python-modules/kafka-python-ng { };
-
   kaggle = callPackage ../development/python-modules/kaggle { };
 
   kagglehub = callPackage ../development/python-modules/kagglehub { };
