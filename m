From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny-cuda-nn: fix build
Date: Mon, 13 Jul 2026 09:58:42 +0000
Message-ID: <541375.patch.74e93976ac41@nixpkgs.nixlore.dev>
In-Reply-To: <541375@nixpkgs.nixlore.dev>
References: <541375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541375/commits/74e93976ac41f9da6bbf9895e83ed77e16173de6
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-cuda-nn/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ti/tiny-cuda-nn/package.nix b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
index c3de3ca9d5e4..f8109356aaee 100644
--- a/pkgs/by-name/ti/tiny-cuda-nn/package.nix
+++ b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
@@ -59,6 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-m73lnXufFQOoYHko8x/gIT2UAuHADAGRxVqDSbW+KlY=";
   };
 
+  postPatch = ''
+    substituteInPlace bindings/torch/setup.py \
+      --replace-fail \
+        "from pkg_resources import parse_version" \
+        "from packaging.version import Version as parse_version"
+  '';
+
   nativeBuildInputs = [
     cmake
     cuda-native-redist
