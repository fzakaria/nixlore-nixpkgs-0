From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciftilib: fix build with cmake4
Date: Tue, 21 Oct 2025 08:21:02 +0000
Message-ID: <454134.patch.2511df88a1fc@nixpkgs.nixlore.dev>
In-Reply-To: <454134@nixpkgs.nixlore.dev>
References: <454134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454134/commits/2511df88a1fc12a7f11ba6137ba94fdac0ee887b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciftilib/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ci/ciftilib/package.nix b/pkgs/by-name/ci/ciftilib/package.nix
index 83a58b6bc351..a9c37a0f4f0b 100644
--- a/pkgs/by-name/ci/ciftilib/package.nix
+++ b/pkgs/by-name/ci/ciftilib/package.nix
@@ -38,11 +38,19 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)" \
+      --replace-fail "CMAKE_POLICY(VERSION 2.8.7)" "CMAKE_POLICY(VERSION 3.10)" \
+      --replace-fail "CMAKE_POLICY(SET CMP0045 OLD)" ""
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/Washington-University/CiftiLib";
     description = "Library for reading and writing CIFTI files";
     maintainers = with maintainers; [ bcdarwin ];
     platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
     license = licenses.bsd2;
   };
 }
