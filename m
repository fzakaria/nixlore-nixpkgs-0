From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.nvidia-dali: add clang stub generator
Date: Mon, 16 Nov 2026 00:55:27 +0000
Message-ID: <588831.patch.1c67344d89d8@nixpkgs.nixlore.dev>
In-Reply-To: <588831@nixpkgs.nixlore.dev>
References: <588831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588831/commits/1c67344d89d88864a3ee69ee52a1744ed86b1033
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [DALI build runs its stub generator with a bare `python`](https://github.com/NVIDIA/DALI/blob/01a648c9386b61a02d68b32399eefb0787e4a5e0/dali/core/CMakeLists.txt#L55-L63).

The Python package now adds the bindings for its own Python.

Assisted-By: Claude Opus 5.5

Ref: #587421
---
 pkgs/development/python-modules/nvidia-dali/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-dali/default.nix b/pkgs/development/python-modules/nvidia-dali/default.nix
index 4b709d8b9570..25cbc08127bc 100644
--- a/pkgs/development/python-modules/nvidia-dali/default.nix
+++ b/pkgs/development/python-modules/nvidia-dali/default.nix
@@ -46,8 +46,11 @@ buildPythonPackage (finalAttrs: {
         --replace-fail "@DALI_INSTALL_REQUIRES_NVCOMP@" ""
     '';
 
-  # The bindings are built with the configuration of the C++ libraries, which CMake checks again.
-  inherit (dali) nativeBuildInputs;
+  # The bindings are built with the configuration of the C++ libraries, which CMake checks again. Their stub generator
+  # needs libclang's bindings for this Python.
+  nativeBuildInputs = dali.nativeBuildInputs ++ [
+    (python.pythonOnBuildForHost.withPackages (ps: [ ps.clang ]))
+  ];
 
   buildInputs = dali.buildInputs ++ [
     dali
