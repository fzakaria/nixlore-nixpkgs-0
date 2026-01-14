From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] python2Packages.pycairo: drop
Date: Wed, 14 Jan 2026 08:37:38 +0000
Message-ID: <479971.patch.00259414d5c1@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/00259414d5c1bfd963d0386ef841962e8e9538be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/pycairo/default.nix       | 66 -------------------
 pkgs/top-level/python2-packages.nix           |  4 +-
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/pycairo/default.nix

diff --git a/pkgs/development/python2-modules/pycairo/default.nix b/pkgs/development/python2-modules/pycairo/default.nix
deleted file mode 100644
index ed4f1f2e6e21..000000000000
--- a/pkgs/development/python2-modules/pycairo/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  meson,
-  ninja,
-  buildPythonPackage,
-  pytest,
-  pkg-config,
-  cairo,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "pycairo";
-  version = "1.18.2";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "pygobject";
-    repo = "pycairo";
-    rev = "v${version}";
-    sha256 = "142145a2whvlk92jijrbf3i2bqrzmspwpysj0bfypw0krzi0aa6j";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/pygobject/pycairo/commit/678edd94d8a6dfb5d51f9c3549e6ee8c90a73744.patch";
-      sha256 = "sha256-HmP69tUGYxZvJ/M9FJHwHTCjb9Kf4aWRyMT4wSymrT0=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-  ];
-
-  # HACK: Don't use the pytestCheckHook because PYTHONPATH
-  # will be added by the Python setuptook breaking meson.
-  checkPhase = ''
-    ${pytest}/bin/pytest
-  '';
-
-  mesonFlags = [
-    # This is only used for figuring out what version of Python is in
-    # use, and related stuff like figuring out what the install prefix
-    # should be, but it does need to be able to execute Python code.
-    "-Dpython=${python.pythonOnBuildForHost.interpreter}"
-  ];
-
-  meta = {
-    description = "Python 2 bindings for cairo";
-    homepage = "https://pycairo.readthedocs.io/";
-    license = with lib.licenses; [
-      lgpl21Only
-      mpl11
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index a5d6050851f7..81af93a7e2e0 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -47,9 +47,7 @@ with super;
 
   pluggy = callPackage ../development/python2-modules/pluggy { };
 
-  pycairo = callPackage ../development/python2-modules/pycairo {
-    inherit (pkgs.buildPackages) meson;
-  };
+  pycairo = disabled super.pycairo;
 
   pyparsing = disabled super.pyparsing;
 
