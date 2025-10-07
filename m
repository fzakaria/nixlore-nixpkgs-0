From: "Michi" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtins: bump cmake minimum version to 3.10
Date: Tue, 07 Oct 2025 22:58:28 +0000
Message-ID: <449694.patch.a5ca56328740@nixpkgs.nixlore.dev>
In-Reply-To: <449694@nixpkgs.nixlore.dev>
References: <449694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449694/commits/a5ca56328740f463e1b339f38df823c8b5bad614
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtins/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtins/package.nix b/pkgs/by-name/li/libtins/package.nix
index 163803e8011c..f38cc3d7a55a 100644
--- a/pkgs/by-name/li/libtins/package.nix
+++ b/pkgs/by-name/li/libtins/package.nix
@@ -45,8 +45,9 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    # See https://github.com/NixOS/nixpkgs/issues/445447
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    # CMake 4 dropped support of versions lower than 3.5,
+    # versions lower than 3.10 are deprecated.
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ];
 
   configureFlags = [
