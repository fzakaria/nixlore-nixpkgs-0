From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] proxsuite-nlp: drop
Date: Wed, 23 Jul 2025 18:20:27 +0000
Message-ID: <427827.patch.3b0f4e48b260@nixpkgs.nixlore.dev>
In-Reply-To: <427827@nixpkgs.nixlore.dev>
References: <427827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427827/commits/3b0f4e48b260cee51bb6969587ae3fe39e1bfed9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

project is archived upstream:
> This repository is archived. Development on nonlinear solvers for control (on Lie groups for robotics) continues on the aligator repository.

and has a dumb config error.

(yes, I'm part of the wrong decisions that lead to this dumb config
error. Sorry for that.)
---
 pkgs/by-name/pr/proxsuite-nlp/package.nix | 79 -----------------------
 pkgs/top-level/python-packages.nix        |  7 --
 2 files changed, 86 deletions(-)
 delete mode 100644 pkgs/by-name/pr/proxsuite-nlp/package.nix

diff --git a/pkgs/by-name/pr/proxsuite-nlp/package.nix b/pkgs/by-name/pr/proxsuite-nlp/package.nix
deleted file mode 100644
index 8ec4d08628f0..000000000000
--- a/pkgs/by-name/pr/proxsuite-nlp/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  cmake,
-  doxygen,
-  eigenrand,
-  example-robot-data,
-  fetchFromGitHub,
-  fmt,
-  fontconfig,
-  graphviz,
-  lib,
-  stdenv,
-  pinocchio,
-  pkg-config,
-  proxsuite,
-  python3Packages,
-  pythonSupport ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "proxsuite-nlp";
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "Simple-Robotics";
-    repo = "proxsuite-nlp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ae8o0R+79qetAsc/KmvtBSVfH9695Cg4bcDBAEzKr6A=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-    pkg-config
-  ]
-  ++ lib.optional pythonSupport python3Packages.pythonImportsCheckHook;
-  checkInputs = [ eigenrand ] ++ lib.optional pythonSupport python3Packages.pytest;
-  propagatedBuildInputs = [
-    example-robot-data
-    fmt
-  ]
-  ++ lib.optionals pythonSupport [
-    python3Packages.pinocchio
-    python3Packages.proxsuite
-  ]
-  ++ lib.optionals (!pythonSupport) [
-    pinocchio
-    proxsuite
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
-    (lib.cmakeBool "BUILD_WITH_PINOCCHIO_SUPPORT" true)
-    (lib.cmakeBool "BUILD_WITH_PROXSUITE_SUPPORT" true)
-  ];
-
-  # Fontconfig error: Cannot load default config file: No such file: (null)
-  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
-
-  # Fontconfig error: No writable cache directories
-  preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
-
-  doCheck = true;
-  pythonImportsCheck = [ "proxsuite_nlp" ];
-
-  meta = {
-    description = "Primal-dual augmented Lagrangian solver for nonlinear programming on manifolds";
-    homepage = "https://github.com/Simple-Robotics/proxsuite-nlp";
-    changelog = "https://github.com/Simple-Robotics/proxsuite-nlp/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ nim65s ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8eb2ed8fda8a..f5db5c011203 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12304,13 +12304,6 @@ self: super: with self; {
     }
   );
 
-  proxsuite-nlp = toPythonModule (
-    pkgs.proxsuite-nlp.override {
-      pythonSupport = true;
-      python3Packages = self;
-    }
-  );
-
   proxy-db = callPackage ../development/python-modules/proxy-db { };
 
   proxy-py = callPackage ../development/python-modules/proxy-py { };
