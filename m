From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.amqplib: remove
Date: Sat, 22 Nov 2025 19:49:04 +0000
Message-ID: <464082.patch.360697950003@nixpkgs.nixlore.dev>
In-Reply-To: <464082@nixpkgs.nixlore.dev>
References: <464082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464082/commits/3606979500030e5b135a42a2192e49d24b62b1dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream
---
 .../python-modules/amqplib/default.nix        | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/amqplib/default.nix

diff --git a/pkgs/development/python-modules/amqplib/default.nix b/pkgs/development/python-modules/amqplib/default.nix
deleted file mode 100644
index 60c66e241491..000000000000
--- a/pkgs/development/python-modules/amqplib/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "amqplib";
-  version = "1.0.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    extension = "tgz";
-    sha256 = "843d69b681a60afd21fbf50f310404ec67fcdf9d13dfcf6e9d41f3b456217e5b";
-  };
-
-  # testing assumes network connection
-  doCheck = false;
-
-  checkPhase = ''
-    ${python.interpreter} tests/client_0_8/run_all.py
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/barryp/py-amqplib";
-    description = "Python client for the Advanced Message Queuing Procotol (AMQP)";
-    license = licenses.lgpl21;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fcf56ad7af20..399bb53c68fe 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -60,6 +60,7 @@ mapAliases {
   abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   amazon_kclpy = throw "'amazon_kclpy' has been renamed to/replaced by 'amazon-kclpy'"; # Converted to throw 2025-10-29
+  amqplib = throw "amqplib has been removed as it was unmaintained upstream"; # Added 2025-11-22
   ansiwrap = throw "ansiwrap has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfacc63e518b..9873dc2e6f1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -664,8 +664,6 @@ self: super: with self; {
 
   amqp = callPackage ../development/python-modules/amqp { };
 
-  amqplib = callPackage ../development/python-modules/amqplib { };
-
   amqtt = callPackage ../development/python-modules/amqtt { };
 
   amshan = callPackage ../development/python-modules/amshan { };
