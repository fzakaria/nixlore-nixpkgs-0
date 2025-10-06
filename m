From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mxnet: bugfix to override CMake warning
Date: Mon, 06 Oct 2025 23:00:56 +0000
Message-ID: <449281.patch.b5641fffccf3@nixpkgs.nixlore.dev>
In-Reply-To: <449281@nixpkgs.nixlore.dev>
References: <449281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449281/commits/b5641fffccf3eeae329d607f7ec25c3b639fe503
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mx/mxnet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mx/mxnet/package.nix b/pkgs/by-name/mx/mxnet/package.nix
index 47941595a72a..82869b89c170 100644
--- a/pkgs/by-name/mx/mxnet/package.nix
+++ b/pkgs/by-name/mx/mxnet/package.nix
@@ -68,6 +68,9 @@ stdenv.mkDerivation rec {
     "-DUSE_MKL_IF_AVAILABLE=OFF"
     "-DUSE_CUDA=OFF"
     "-DUSE_CUDNN=OFF"
+    # New versions of CMake refuse to build 3rdparty/googletest/googletest as it specifies a 2.x version of
+    # CMake
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
