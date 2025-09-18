From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.snap-helpers: remove package
Date: Thu, 18 Sep 2025 10:31:12 +0000
Message-ID: <443998.patch.067ea0b5a3cc@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/067ea0b5a3cc3136ef63cdcb7515abb4bd92f83e
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snap-helpers/default.nix   | 50 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/snap-helpers/default.nix

diff --git a/pkgs/development/python-modules/snap-helpers/default.nix b/pkgs/development/python-modules/snap-helpers/default.nix
deleted file mode 100644
index 5a5e0a75bd00..000000000000
--- a/pkgs/development/python-modules/snap-helpers/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  nix-update-script,
-  pyyaml,
-  setuptools,
-  pytestCheckHook,
-  pytest-mock,
-}:
-
-buildPythonPackage rec {
-  pname = "snap-helpers";
-  version = "0.4.2";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "albertodonato";
-    repo = "snap-helpers";
-    tag = version;
-    hash = "sha256-7JBvrD4WNOcFSVx3xauk4JgiVGKWuUEdUMRlH7mudE4=";
-  };
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ pyyaml ];
-
-  pythonImportsCheck = [ "snaphelpers" ];
-
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Interact with snap configuration and properties from inside a snap";
-    homepage = "https://github.com/albertodonato/snap-helpers";
-    changelog = "https://github.com/albertodonato/snap-helpers/releases/tag/${version}";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adcbf4e197bf..ee1eb49f4814 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17001,8 +17001,6 @@ self: super: with self; {
 
   snakeviz = callPackage ../development/python-modules/snakeviz { };
 
-  snap-helpers = callPackage ../development/python-modules/snap-helpers { };
-
   snapcast = callPackage ../development/python-modules/snapcast { };
 
   snappy-15-knots = callPackage ../development/python-modules/snappy-15-knots { };
