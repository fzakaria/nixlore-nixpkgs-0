From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xva-img: fix build with cmake4
Date: Mon, 20 Oct 2025 01:02:43 +0000
Message-ID: <453668.patch.72334db2d19c@nixpkgs.nixlore.dev>
In-Reply-To: <453668@nixpkgs.nixlore.dev>
References: <453668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453668/commits/72334db2d19c9bab5d6ebbc55c7fe9edb065c30d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xva-img/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xv/xva-img/package.nix b/pkgs/by-name/xv/xva-img/package.nix
index 84d72f57b0cf..32ba5ad35fd1 100644
--- a/pkgs/by-name/xv/xva-img/package.nix
+++ b/pkgs/by-name/xv/xva-img/package.nix
@@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
     xxHash
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = {
     maintainers = [ ];
     description = "Tool for converting Xen images to raw and back";
