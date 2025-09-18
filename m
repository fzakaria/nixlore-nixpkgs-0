From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.spdx-lookup: remove package
Date: Thu, 18 Sep 2025 10:31:13 +0000
Message-ID: <443998.patch.486d2d1565f6@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/486d2d1565f6e3831c20031c4d27e35e67466457
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spdx-lookup/default.nix    | 44 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/spdx-lookup/default.nix

diff --git a/pkgs/development/python-modules/spdx-lookup/default.nix b/pkgs/development/python-modules/spdx-lookup/default.nix
deleted file mode 100644
index ab77c86063b6..000000000000
--- a/pkgs/development/python-modules/spdx-lookup/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  nix-update-script,
-  setuptools,
-  spdx,
-}:
-
-buildPythonPackage rec {
-  pname = "spdx-lookup";
-  version = "0.3.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bbqsrc";
-    repo = "spdx-lookup-python";
-    tag = "v${version}";
-    hash = "sha256-jtzhqRAj1BWdU8AuR7Gr343mL5alLXhi+SyCkCI5AAU=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ spdx ];
-
-  pythonImportsCheck = [ "spdx_lookup" ];
-
-  # upstream has no tests
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "SPDX license list query tool";
-    homepage = "https://github.com/bbqsrc/spdx-lookup-python";
-    changelog = "https://github.com/bbqsrc/spdx-lookup-python/releases/tag/v${version}";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee1eb49f4814..79000460907b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17155,8 +17155,6 @@ self: super: with self; {
 
   spdx = callPackage ../development/python-modules/spdx { };
 
-  spdx-lookup = callPackage ../development/python-modules/spdx-lookup { };
-
   spdx-tools = callPackage ../development/python-modules/spdx-tools { };
 
   speak2mary = callPackage ../development/python-modules/speak2mary { };
