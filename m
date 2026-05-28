From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: fix rpath on darwin
Date: Thu, 28 May 2026 02:20:52 +0000
Message-ID: <525092.patch.43348a3ea307@nixpkgs.nixlore.dev>
In-Reply-To: <525092@nixpkgs.nixlore.dev>
References: <525092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525092/commits/43348a3ea30711cde83be4bea60a05cd00a4e14b
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 0bfb17de83b2..87c0c6940836 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -147,6 +147,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       "return PathString{};" \
       "return PathString(\"$out/lib/\");"
   ''
+  + lib.optionalString effectiveStdenv.hostPlatform.isDarwin ''
+    substituteInPlace cmake/onnxruntime.cmake \
+      --replace-fail "INSTALL_NAME_DIR @rpath" "INSTALL_NAME_DIR $out/lib"
+  ''
   + lib.optionalString rocmSupport ''
     patchShebangs tools/ci_build/hipify-perl
   ''
