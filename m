From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-cuda-nn: fix build with torch 2.14
Date: Sun, 08 Nov 2026 01:35:49 +0000
Message-ID: <584784.patch.1c73cbbe23e7@nixpkgs.nixlore.dev>
In-Reply-To: <584784@nixpkgs.nixlore.dev>
References: <584784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584784/commits/1c73cbbe23e7361050173ab3a346a3b4d8b29c9a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ti/tiny-cuda-nn/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ti/tiny-cuda-nn/package.nix b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
index dcb39102264b..480141d8c40e 100644
--- a/pkgs/by-name/ti/tiny-cuda-nn/package.nix
+++ b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
@@ -74,6 +74,13 @@ backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         "m.set_slice3x3(" \
         "m.set_slice_3x3("
+  ''
+  # torch >= 2.14 headers require C++20, while setup.py builds the torch bindings as C++17.
+  + ''
+    substituteInPlace bindings/torch/setup.py \
+      --replace-fail \
+        'base_cflags = [f"-std=c++{cpp_standard}"]' \
+        'base_cflags = ["-std=c++20"]'
   '';
 
   nativeBuildInputs = [
