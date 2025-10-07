From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipu6-camera-hal: fix build with cmake4
Date: Tue, 07 Oct 2025 08:11:22 +0000
Message-ID: <449406.patch.aa338e337beb@nixpkgs.nixlore.dev>
In-Reply-To: <449406@nixpkgs.nixlore.dev>
References: <449406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449406/commits/aa338e337bebbee21f86586b64cdd6b41d041ac8
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ipu6-camera-hal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ipu6-camera-hal/default.nix b/pkgs/development/libraries/ipu6-camera-hal/default.nix
index 71d0e2f5408d..79d40d205e32 100644
--- a/pkgs/development/libraries/ipu6-camera-hal/default.nix
+++ b/pkgs/development/libraries/ipu6-camera-hal/default.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation {
     "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
     "-DCMAKE_INSTALL_SUB_PATH=${ipuTarget}"
     "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   NIX_CFLAGS_COMPILE = [
