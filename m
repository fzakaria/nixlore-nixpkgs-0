From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zxing-cpp: separate outputs
Date: Wed, 11 Nov 2026 19:31:00 +0000
Message-ID: <586875.patch.56da1bb8b6fb@nixpkgs.nixlore.dev>
In-Reply-To: <586875@nixpkgs.nixlore.dev>
References: <586875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586875/commits/56da1bb8b6fb6794303ffb9169e5d81a93565af2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preparation for enabling the example binaries
---
 pkgs/by-name/zx/zxing-cpp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 8a6b3e6b0a3e..14e612a97e7b 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     stb
   ];
 
+  outputs = [
+    "lib"
+    "dev"
+    "out"
+  ];
+
   cmakeFlags = [
     "-DZXING_BLACKBOX_TESTS=OFF"
     "-DZXING_DEPENDENCIES=LOCAL"
