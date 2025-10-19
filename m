From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 25.1 -> 28.2
Date: Sun, 19 Oct 2025 16:48:39 +0000
Message-ID: <452172.c3419800429@nixpkgs.nixlore.dev>
In-Reply-To: <452172@nixpkgs.nixlore.dev>
References: <452172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452172#issuecomment-3419800429
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 these are the changes needed to get this to compile. I also pushed up an example commit here: https://github.com/andrewzah/nixpkgs/blob/1609e1387d912a27d6aacd809949110f734d1e20/pkgs/applications/blockchains/nano-wallet/default.nix
```diff
diff --git a/pkgs/applications/blockchains/nano-wallet/default.nix b/pkgs/applications/blockchains/nano-wallet/default.nix
index ee5845800e58..9adec74a2929 100644
--- a/pkgs/applications/blockchains/nano-wallet/default.nix
+++ b/pkgs/applications/blockchains/nano-wallet/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  #fetchpatch,
+  fetchpatch,
   cmake,
   pkg-config,
   wrapQtAppsHook,
@@ -11,9 +11,7 @@
   qtbase,
   python3,
 }:
-
 stdenv.mkDerivation rec {
-
   pname = "nano-wallet";
   version = "28.2";
 
@@ -25,19 +23,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-Wo1Gd6dOnCoPiGmuJQhZmKKSg7LrKpfdvLNNKBYTUWI=";
   };
 
-  #patches = [
-  #  # Fix gcc-13 build failure due to missing <cstdint> includes.
-  #  (fetchpatch {
-  #    name = "gcc-13.patch";
-  #    url = "https://github.com/facebook/rocksdb/commit/88edfbfb5e1cac228f7cc31fbec24bb637fe54b1.patch";
-  #    stripLen = 1;
-  #    extraPrefix = "submodules/rocksdb/";
-  #    hash = "sha256-HhlIYyPzIZFuyzHTUPz3bXgXiaFSQ8pVrLLMzegjTgE=";
-  #  })
-  #];
-
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
+  patches = [
+    # fix issue with <algorithm> include
+    (fetchpatch {
+      url = "https://github.com/nanocurrency/nano-node/commit/1835a04dbbd1f6970649d7f72c454831432dd01f.patch";
+      hash = "sha256-IpC4yaIbJzQWYIC0QGXYQ345g6JnD2+xZG30qAQ1ubo=";
+    })
+  ];
+
   cmakeFlags =
     let
       options = {
@@ -80,10 +75,9 @@ stdenv.mkDerivation rec {
     description = "Wallet for Nano cryptocurrency";
     homepage = "https://nano.org/en/wallet/";
     license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jluttine ];
     # Fails on Darwin. See:
     # https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-386800962
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jluttine ];
   };
-
 }
```
