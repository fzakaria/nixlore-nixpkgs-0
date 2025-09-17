From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_rapidjson:_don=E2=80=99t_build_examples?=
Date: Wed, 17 Sep 2025 02:00:20 +0000
Message-ID: <443632.patch.2ca025c38eeb@nixpkgs.nixlore.dev>
In-Reply-To: <443632@nixpkgs.nixlore.dev>
References: <443632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443632/commits/2ca025c38eebbf1af86f359ce64b775a5369bb73
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These don’t build with CMake 4 due to their minimum version not
being updated, and we weren’t installing them anyway, so it was
pretty pointless.
---
 pkgs/by-name/ra/rapidjson/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 44f01c91763e..1d88b3b0d8c1 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "RAPIDJSON_BUILD_DOC" true)
     (lib.cmakeBool "RAPIDJSON_BUILD_TESTS" true)
-    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" true)
+    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" false)
     # gtest 1.13+ requires C++14 or later.
     (lib.cmakeBool "RAPIDJSON_BUILD_CXX11" false)
     (lib.cmakeBool "RAPIDJSON_BUILD_CXX17" true)
