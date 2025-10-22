From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marl: fix build with cmake4
Date: Wed, 22 Oct 2025 12:53:18 +0000
Message-ID: <454541.patch.dacb222c4bd1@nixpkgs.nixlore.dev>
In-Reply-To: <454541@nixpkgs.nixlore.dev>
References: <454541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454541/commits/dacb222c4bd18164436aca370a1f53ea496dc321
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/marl/package.nix b/pkgs/by-name/ma/marl/package.nix
index ae5e576bc9c7..b2e338d11bca 100644
--- a/pkgs/by-name/ma/marl/package.nix
+++ b/pkgs/by-name/ma/marl/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation {
   # Turn on the flag to install after building the library.
   cmakeFlags = [ "-DMARL_INSTALL=ON" ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/google/marl";
     description = "Hybrid thread / fiber task scheduler written in C++ 11";
