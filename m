From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] liblqr1: fix build on darwin
Date: Wed, 17 Dec 2025 08:35:48 +0000
Message-ID: <471587.patch.605184768dd2@nixpkgs.nixlore.dev>
In-Reply-To: <471587@nixpkgs.nixlore.dev>
References: <471587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471587/commits/605184768dd2605049b8e927449790ac2e1339c3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change `env.NIX_CFLAGS_COMPILE = "-std=gnu17"` to only apply to gcc

Fixes build failure with clangStdenv and darwin:
```
checking how to run the C++ preprocessor... /lib/cpp
configure: error: in `/build/source':
configure: error: C++ preprocessor "/lib/cpp" fails sanity check
See `config.log' for more details
...
configure:4591: clang++ -c   conftest.cpp >&5
error: invalid argument '-std=gnu17' not allowed with 'C++'
```
---
 pkgs/by-name/li/liblqr1/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liblqr1/package.nix b/pkgs/by-name/li/liblqr1/package.nix
index b6737fb2306f..337381f04d71 100644
--- a/pkgs/by-name/li/liblqr1/package.nix
+++ b/pkgs/by-name/li/liblqr1/package.nix
@@ -23,7 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # Fix build with gcc15
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
 
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ glib ];
