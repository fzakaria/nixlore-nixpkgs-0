From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opentoonz: force CMake compatibility
Date: Thu, 09 Oct 2025 20:29:52 +0000
Message-ID: <450433.patch.7681e731c911@nixpkgs.nixlore.dev>
In-Reply-To: <450433@nixpkgs.nixlore.dev>
References: <450433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450433/commits/7681e731c911117d971f0b1cac3b957165485190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentoonz/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/op/opentoonz/package.nix b/pkgs/by-name/op/opentoonz/package.nix
index 978f0fa3ac1e..71d4e1c71662 100644
--- a/pkgs/by-name/op/opentoonz/package.nix
+++ b/pkgs/by-name/op/opentoonz/package.nix
@@ -2,6 +2,7 @@
   boost,
   cmake,
   fetchFromGitHub,
+  fetchpatch2,
   libglut,
   freetype,
   glew,
@@ -126,6 +127,17 @@ stdenv.mkDerivation {
 
   postUnpack = "sourceRoot=$sourceRoot/toonz";
 
+  patches = [
+    # CMake compatibility hotfix.
+    # Please remove after opentoonz-ver > 1.7.1.1
+    (fetchpatch2 {
+      url = "https://github.com/opentoonz/opentoonz/compare/v1.7.1.1...b56fc841ed94e46fdc5a478e5c135d5404800c9d.patch?full_index=1";
+      hash = "sha256-Wwp6gBYxEZ8t2c0v1b0iVkY8kuyRPCv/KYEVcd9CQwM=";
+      includes = [ "sources/CMakeLists.txt" ];
+      stripLen = 1;
+    })
+  ];
+
   cmakeDir = "../sources";
   cmakeFlags = [
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
