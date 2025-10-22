From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microdnf: fix build with cmake4
Date: Wed, 22 Oct 2025 15:46:17 +0000
Message-ID: <454581.patch.eb5909f1da61@nixpkgs.nixlore.dev>
In-Reply-To: <454581@nixpkgs.nixlore.dev>
References: <454581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454581/commits/eb5909f1da617d2bd63eebe2ccb419f3d0eb8e14
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microdnf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mi/microdnf/package.nix b/pkgs/by-name/mi/microdnf/package.nix
index 989eeeed5cbf..ddd1e88fc884 100644
--- a/pkgs/by-name/mi/microdnf/package.nix
+++ b/pkgs/by-name/mi/microdnf/package.nix
@@ -41,6 +41,13 @@ stdenv.mkDerivation rec {
     pcre2.dev
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"
+
+    sed -i '/^target_link_libraries *(microdnf/i set_target_properties(microdnf PROPERTIES ENABLE_EXPORTS ON)' dnf/CMakeLists.txt
+  '';
+
   meta = {
     description = "Lightweight implementation of dnf in C";
     homepage = "https://github.com/rpm-software-management/microdnf";
