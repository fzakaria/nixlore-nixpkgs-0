From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fmpy: fix build with structured attributes
Date: Sat, 14 Nov 2026 22:23:35 +0000
Message-ID: <588379.patch.cb80c06ed95d@nixpkgs.nixlore.dev>
In-Reply-To: <588379@nixpkgs.nixlore.dev>
References: <588379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588379/commits/cb80c06ed95d1c449e022f8116ec5f6efce5e251
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.1)
---
 pkgs/development/python-modules/fmpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
index 99b7699ae935..3570e95eba4f 100644
--- a/pkgs/development/python-modules/fmpy/default.nix
+++ b/pkgs/development/python-modules/fmpy/default.nix
@@ -104,14 +104,14 @@ buildPythonPackage rec {
   # We run these cmake builds and then run the standard
   # buildPythonPackage phases.
   preBuild = ''
-    cmakeFlags="-S native/src -B native/src/build -D CVODE_INSTALL_DIR=${passthru.cvode}"
+    cmakeFlags=(-S native/src -B native/src/build -D CVODE_INSTALL_DIR=${passthru.cvode})
     cmakeConfigurePhase
     cmake --build native/src/build --config Release
   ''
   # reimplementation of native/build_remoting.py
   # 2025-10-25: fix cmake 4 compatibility
   + lib.optionalString (enableRemoting && stdenv.hostPlatform.isLinux) ''
-    cmakeFlags="-S native/remoting -B remoting/linux64 -D RPCLIB=${rpclib} -D CMAKE_POLICY_VERSION_MINIMUM=3.10"
+    cmakeFlags=(-S native/remoting -B remoting/linux64 -D RPCLIB=${rpclib} -D CMAKE_POLICY_VERSION_MINIMUM=3.10)
     cmakeConfigurePhase
     cmake --build remoting/linux64 --config Release
   ''
