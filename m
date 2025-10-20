From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sorcer: fix build with cmake4
Date: Mon, 20 Oct 2025 19:44:14 +0000
Message-ID: <453966.patch.4faba5fe3c25@nixpkgs.nixlore.dev>
In-Reply-To: <453966@nixpkgs.nixlore.dev>
References: <453966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453966/commits/4faba5fe3c25a7cba69563f50069dcc6ef82312c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sorcer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/sorcer/package.nix b/pkgs/by-name/so/sorcer/package.nix
index baf38880f80e..d9a31a060864 100644
--- a/pkgs/by-name/so/sorcer/package.nix
+++ b/pkgs/by-name/so/sorcer/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation rec {
     # Fix build with lv2 1.18: https://github.com/brummer10/guitarix/commit/c0334c72
     find . -type f -exec fgrep -q LV2UI_Descriptor {} \; \
       -exec sed -i {} -e 's/const struct _\?LV2UI_Descriptor/const LV2UI_Descriptor/' \;
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   installPhase = ''
