From: "thomX75" <155175728+thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsuae: fix build with GCC 16
Date: Sun, 22 Nov 2026 00:05:22 +0000
Message-ID: <591527.patch.7d479c6b0bc7@nixpkgs.nixlore.dev>
In-Reply-To: <591527@nixpkgs.nixlore.dev>
References: <591527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591527/commits/7d479c6b0bc77f3693ec45ba7aab5b1535a5dfb0
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 defaults to C++20, where std::numbers clashes with the numbers array in src/statusline.cpp. Build with -std=gnu++17 instead.

Assisted-by: Claude (claude.ai) Sonnet 5.5
---
 pkgs/by-name/fs/fsuae/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
index 8ede69e01818..c7d9c146f224 100644
--- a/pkgs/by-name/fs/fsuae/package.nix
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -59,6 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  # GCC 16 defaults to C++20, where std::numbers clashes with the
+  # `numbers` array in src/statusline.cpp. Build with C++17 like older GCC.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu++17";
+
   strictDeps = true;
 
   # Make sure that the build timestamp is not included in the archive
