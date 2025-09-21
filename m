From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] opencascade-occt: fix build with cmake 4
Date: Sun, 21 Sep 2025 05:31:48 +0000
Message-ID: <444862.patch.a431cb383acb@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/a431cb383acb7cf606b5e17969d64ae29d94277f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 5e0edc8a9ade..f211a6ae7994 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -65,6 +65,9 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "USE_RAPIDJSON" true)
     # Enable exception handling for release builds.
     (lib.cmakeBool "BUILD_RELEASE_DISABLE_EXCEPTIONS" false)
+    # cmake 4 compatibility, old versions upstream need like 3 patches to get to a
+    # supported version, so just use the big hammer
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ]
   ++ lib.optionals withVtk [
     (lib.cmakeBool "USE_VTK" true)
