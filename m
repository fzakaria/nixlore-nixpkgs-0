From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: remove workaround for local-ai
Date: Fri, 10 Oct 2025 23:29:23 +0000
Message-ID: <450840.patch.3084908a0790@nixpkgs.nixlore.dev>
In-Reply-To: <450840@nixpkgs.nixlore.dev>
References: <450840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450840/commits/3084908a0790a885b3cb910ac0497456689705b4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`local-ai` package is marked broken. It uses `overrideAttrs` to override
`llama-cpp` package, which is not advised and puts maintenance burden on
`llama-cpp` maintainers.

If and when the `local-ai` package is unbroken, it should stop using
`overrideAttrs` on `llama-cpp`. Instead, if they still have to build
against a non-standard `llama-cpp` revision, they should maintain the
`llama-cpp` derivation on their own.
---
 pkgs/by-name/ll/llama-cpp/package.nix | 13 -------------
 pkgs/by-name/lo/local-ai/package.nix  |  2 +-
 2 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 626336395493..4fd8d35ddd6f 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -91,19 +91,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   patches = lib.optionals vulkanSupport [ ./disable_bfloat16.patch ];
 
-  postPatch = ''
-    # Workaround for local-ai package which overrides this package to an older llama-cpp
-    if [ -f ./ggml/src/ggml-metal.m ]; then
-      substituteInPlace ./ggml/src/ggml-metal.m \
-        --replace-fail '[bundle pathForResource:@"ggml-metal" ofType:@"metal"];' "@\"$out/bin/ggml-metal.metal\";"
-    fi
-
-    if [ -f ./ggml/src/ggml-metal/ggml-metal.m ]; then
-      substituteInPlace ./ggml/src/ggml-metal/ggml-metal.m \
-        --replace-fail '[bundle pathForResource:@"ggml-metal" ofType:@"metal"];' "@\"$out/bin/ggml-metal.metal\";"
-    fi
-  '';
-
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 4775b23875e4..7f166b3a1eb5 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -112,7 +112,7 @@ let
           hash = "sha256-b9B5I3EbBFrkWc6RLXMWcCRKayyWjlGuQrogUcrISrc=";
           fetchSubmodules = true;
         };
-        postPatch = prev.postPatch + ''
+        postPatch = ''
           cd examples
           cp -r --no-preserve=mode ${src}/backend/cpp/llama grpc-server
           cp llava/clip* llava/llava.* grpc-server
