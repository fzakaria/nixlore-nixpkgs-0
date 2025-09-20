From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ilbc: fix build with cmake 4
Date: Sat, 20 Sep 2025 11:26:13 +0000
Message-ID: <444603.patch.d999f683b727@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603/commits/d999f683b7276af7c44fef6861db2a29b4c6f579
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilbc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/il/ilbc/package.nix b/pkgs/by-name/il/ilbc/package.nix
index e529e9b4c6d8..b8e34d5d8f3d 100644
--- a/pkgs/by-name/il/ilbc/package.nix
+++ b/pkgs/by-name/il/ilbc/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     cp -v ${./CMakeLists.txt} CMakeLists.txt
   '';
 
+  # Fixes the build with CMake 4
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
   meta = {
     platforms = lib.platforms.unix;
   };
