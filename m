From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensmt: 2.7.0 -> 2.9.2
Date: Sun, 19 Oct 2025 04:41:49 +0000
Message-ID: <453424.patch.22f1c077d0f9@nixpkgs.nixlore.dev>
In-Reply-To: <453424@nixpkgs.nixlore.dev>
References: <453424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453424/commits/22f1c077d0f9c3232e96e4ba6433203459f637fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmt/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/opensmt/package.nix b/pkgs/by-name/op/opensmt/package.nix
index ab9b532d06ac..20c51dead267 100644
--- a/pkgs/by-name/op/opensmt/package.nix
+++ b/pkgs/by-name/op/opensmt/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "opensmt";
-  version = "2.7.0";
+  version = "2.9.2";
 
   src = fetchFromGitHub {
     owner = "usi-verification-and-security";
     repo = "opensmt";
     rev = "v${version}";
-    sha256 = "sha256-zhNNnwc41B4sNq50kPub29EYhqV+FoDKRD/CLHnVyZw=";
+    sha256 = "sha256-xKpYABMn2bsXRg2PMjiMhsx6+FbAsxitLRnmqa1kmu0=";
   };
 
   nativeBuildInputs = [
@@ -31,17 +31,14 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libedit
     gmpxx
+    gtest
   ]
   ++ lib.optional enableReadline readline;
 
   preConfigure = ''
     substituteInPlace test/CMakeLists.txt \
-      --replace 'FetchContent_Populate' '#FetchContent_Populate'
+      --replace-fail 'FetchContent_MakeAvailable' '#FetchContent_MakeAvailable'
   '';
-  cmakeFlags = [
-    "-Dgoogletest_SOURCE_DIR=${gtest.src}"
-    "-Dgoogletest_BINARY_DIR=./gtest-build"
-  ];
 
   meta = with lib; {
     broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
