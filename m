From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlrender: fix build with GCC 16
Date: Fri, 13 Nov 2026 03:51:39 +0000
Message-ID: <587496.patch.e5f4b7bf45ab@nixpkgs.nixlore.dev>
In-Reply-To: <587496@nixpkgs.nixlore.dev>
References: <587496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587496/commits/e5f4b7bf45ab60bb0554a9ac75b18c84349e4f48
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use C++17 to match the upstream SuperBuild and avoid incompatible u8string() conversions with GCC 16’s default C++20 mode.

Assisted-by: Claude-Code:GPT-6.1
Assisted-by: Claude-Code:GLM-5.3
---
 pkgs/by-name/tl/tlrender/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index a269a19c1f7f..6166378057dd 100644
--- a/pkgs/by-name/tl/tlrender/package.nix
+++ b/pkgs/by-name/tl/tlrender/package.nix
@@ -116,6 +116,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableUsd [ openusd ];
 
   cmakeFlags = [
+    # Match the upstream SuperBuild; GCC 16's default C++20 breaks u8string() conversions.
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+
     (lib.cmakeBool "TLRENDER_NET" enableNet)
     (lib.cmakeBool "TLRENDER_OCIO" enableOcio)
     (lib.cmakeBool "TLRENDER_SDL2" enableSdl2)
