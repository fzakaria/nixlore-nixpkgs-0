From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] openjpeg: fix CVE-2026-6192
Date: Sun, 18 Oct 2026 05:20:54 +0000
Message-ID: <575490.patch.09e0ddf582a4@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/09e0ddf582a4b37ac52df6c623c11699f31324a6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c0c1a10445d63c38526a73df255d213d06726a0)
---
 pkgs/by-name/op/openjpeg/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index bce784c942d7..5eff366e73af 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   cmake,
   pkg-config,
   libpng,
@@ -49,6 +49,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-HSXGdpHUbwlYy5a+zKpcLo2d+b507Qf5nsaMghVBlZ8=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-6192.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/uclouvain/openjpeg/pull/1621.patch?full_index=1";
+      hash = "sha256-TyDcugRF8fPCA4H5HzGCAKcfx5m3nWsaeMieUbU7OEI=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
