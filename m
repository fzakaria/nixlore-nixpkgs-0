From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencascade-occt: enable exceptions
Date: Wed, 13 Aug 2025 01:47:20 +0000
Message-ID: <433252.patch.6b353e084d19@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252/commits/6b353e084d1999f2dfcecf3e1367111b562f536f
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index a542df3d95d4..6314c6bb4105 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
   cmakeFlags = [
     "-DUSE_RAPIDJSON=ON"
+    # Enable exception handling for release builds.
+    (lib.cmakeBool "BUILD_RELEASE_DISABLE_EXCEPTIONS" false)
   ]
   ++ lib.optionals withVtk [
     (lib.cmakeBool "USE_VTK" true)
