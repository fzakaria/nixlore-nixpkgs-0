From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loguru: 2.1.0 -> 2.2.0
Date: Thu, 10 Sep 2026 15:05:01 +0000
Message-ID: <561939.patch.3779f7e2766c@nixpkgs.nixlore.dev>
In-Reply-To: <561939@nixpkgs.nixlore.dev>
References: <561939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561939/commits/3779f7e2766c17b515c5e1d11ceeff3b8816df94
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loguru/package.nix | 28 +++++++---------------------
 1 file changed, 7 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/lo/loguru/package.nix b/pkgs/by-name/lo/loguru/package.nix
index 1e756df73b51..570fb8f0b03c 100644
--- a/pkgs/by-name/lo/loguru/package.nix
+++ b/pkgs/by-name/lo/loguru/package.nix
@@ -2,35 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "loguru";
-  version = "2.1.0-unstable-2023-04-06";
+  version = "2.2.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "emilk";
     repo = "loguru";
-    rev = "4adaa185883e3c04da25913579c451d3c32cfac1";
-    hash = "sha256-NpMKyjCC06bC5B3xqgDr2NgA9RsPEeiWr9GbHrHHzZ8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b1aBpeIsHd/RxQkWZFFYnbg7yHI14Rfnz7k6C65vgq0=";
   };
 
-  patches = [
-    # See https://github.com/emilk/loguru/issues/249
-    # The following patches are coming from a fork and fix builds on Darwin
-    # Hopefully they will be merged in the main repository soon.
-    (fetchpatch {
-      url = "https://github.com/virtuosonic/loguru/commit/e1ffdc4149083cc221d44b666a0f7e3ec4a87259.patch";
-      hash = "sha256-fYdS8+qfgyj1J+T6H434jDGK/L+VYq+L22CQ7M/uiXE=";
-    })
-    (fetchpatch {
-      url = "https://github.com/virtuosonic/loguru/commit/743777bea361642349d4673e6a0a55912849c14f.patch";
-      hash = "sha256-3FhH7zdkzHuXSirSCr8A3uHg8UpSfEM02AkR0ZSG0Yw=";
-    })
-  ];
-
   cmakeFlags = [
     "-DLOGURU_WITH_STREAMS=1"
   ];
@@ -43,7 +29,7 @@ stdenv.mkDerivation {
     description = "Lightweight C++ logging library";
     homepage = "https://github.com/emilk/loguru";
     license = lib.licenses.unlicense;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.platforms.all;
   };
-}
+})
