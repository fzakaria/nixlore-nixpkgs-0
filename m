From: "Thomas Heijligen" <thomas.heijligen@stud.tu-darmstadt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e3-testsuite: drop
Date: Mon, 16 Nov 2026 20:20:00 +0000
Message-ID: <589157.patch.ad93af5b2eaa@nixpkgs.nixlore.dev>
In-Reply-To: <589157@nixpkgs.nixlore.dev>
References: <589157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589157/commits/ad93af5b2eaaee7eee7fc1c4004f6d1c46f03c8a
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally added to test gnatprove, this never materialized. Drop it as I
have nolonger a usecase for it.
---
 .../python-modules/e3-testsuite/default.nix   | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  3 +-
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/e3-testsuite/default.nix

diff --git a/pkgs/development/python-modules/e3-testsuite/default.nix b/pkgs/development/python-modules/e3-testsuite/default.nix
deleted file mode 100644
index 5c70b6d17467..000000000000
--- a/pkgs/development/python-modules/e3-testsuite/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  e3-core,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "e3-testsuite";
-  version = "27.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "AdaCore";
-    repo = "e3-testsuite";
-    tag = "v${version}";
-    hash = "sha256-qG8SHwogBle3demgFJCqcfCh5ktLvOqh2XSwxPCANFk=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ e3-core ];
-
-  pythonImportsCheck = [ "e3" ];
-
-  meta = {
-    description = "Generic testsuite framework in Python";
-    changelog = "https://github.com/AdaCore/e3-testsuite/releases/tag/${src.tag}";
-    homepage = "https://github.com/AdaCore/e3-testsuite/";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ heijligen ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d760c296947e..b11fd5b19ed3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -249,7 +249,8 @@ mapAliases {
   duct-py = duct; # added 2026-10-13
   dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
   dynd = throw "'dynd' has been removed due to lack of maintenance"; # added 2026-03-24
-  easyeda2ato = throw "easyeda2ato as been removed in favor of atopile-easyda2kicad"; # added 2025-06-08
+  e3-testsuite = throw "e3-testsuite has been removed due to lack of maintenance"; # added 2026-11-17
+  easyeda2ato = throw "easyeda2ato has been removed in favor of atopile-easyda2kicad"; # added 2025-06-08
   EasyProcess = throw "'EasyProcess' has been renamed to/replaced by 'easyprocess'"; # Converted to throw 2025-10-29
   editdistance-s = throw "editdistance-s has been removed since it was added solely for the identity package, which has moved on to ukkonen"; # added 2025-08-04
   elegy = throw "elegy has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa05697b6751..83d0e1c78a82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5444,8 +5444,6 @@ self: super: with self; {
 
   e3-core = callPackage ../development/python-modules/e3-core { };
 
-  e3-testsuite = callPackage ../development/python-modules/e3-testsuite { };
-
   e3nn = callPackage ../development/python-modules/e3nn { };
 
   eagle100 = callPackage ../development/python-modules/eagle100 { };
