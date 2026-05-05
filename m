From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsquish: fix build on aarch64-linux
Date: Tue, 05 May 2026 06:06:52 +0000
Message-ID: <516751.patch.b45156e0c9be@nixpkgs.nixlore.dev>
In-Reply-To: <516751@nixpkgs.nixlore.dev>
References: <516751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516751/commits/b45156e0c9be8a0e5557da55c08efcf9e96bb094
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsquish/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsquish/package.nix b/pkgs/by-name/li/libsquish/package.nix
index e62af249fa52..adb805525272 100644
--- a/pkgs/by-name/li/libsquish/package.nix
+++ b/pkgs/by-name/li/libsquish/package.nix
@@ -30,7 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
-  ];
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isx86) (lib.cmakeBool "BUILD_SQUISH_WITH_SSE2" false);
 
   meta = {
     description = "Library for compressing images with the DXT/S3TC standard";
