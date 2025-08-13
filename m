From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencascade-occt: use cmakeBool for all bool flags
Date: Wed, 13 Aug 2025 01:47:21 +0000
Message-ID: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252/commits/205d89f72385833f9b4312babbdac9b8b4fd0a31
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 6314c6bb4105..5e0edc8a9ade 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
   cmakeFlags = [
-    "-DUSE_RAPIDJSON=ON"
+    (lib.cmakeBool "USE_RAPIDJSON" true)
     # Enable exception handling for release builds.
     (lib.cmakeBool "BUILD_RELEASE_DISABLE_EXCEPTIONS" false)
   ]
