From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pykdl: 1.5.1 -> 1.5.3
Date: Sun, 19 Oct 2025 00:57:45 +0000
Message-ID: <453384.patch.27f8b5633310@nixpkgs.nixlore.dev>
In-Reply-To: <453384@nixpkgs.nixlore.dev>
References: <453384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453384/commits/27f8b56333101ef98ebcde4a27d0d7c2e01cc28b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykdl/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/pykdl/default.nix b/pkgs/development/python-modules/pykdl/default.nix
index 6670f6d145d0..49409e6bb131 100644
--- a/pkgs/development/python-modules/pykdl/default.nix
+++ b/pkgs/development/python-modules/pykdl/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   toPythonModule,
-  fetchpatch,
   cmake,
   pybind11,
   orocos-kdl,
@@ -17,15 +16,6 @@ toPythonModule (
 
     sourceRoot = "${orocos-kdl.src.name}/python_orocos_kdl";
 
-    patches = [
-      # Support system pybind11; the vendored copy doesn't support Python 3.11
-      (fetchpatch {
-        url = "https://github.com/orocos/orocos_kinematics_dynamics/commit/e25a13fc5820dbca6b23d10506407bca9bcdd25f.patch";
-        hash = "sha256-NGMVGEYsa7hVX+SgRZgeSm93BqxFR1uiyFvzyF5H0Y4=";
-        stripLen = 1;
-      })
-    ];
-
     # Fix hardcoded installation path
     postPatch = ''
       substituteInPlace CMakeLists.txt \
