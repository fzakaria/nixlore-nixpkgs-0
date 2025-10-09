From: "fredrikr79" <fredrikrobertsen7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xss-lock: fix build with CMake 3.31+
Date: Thu, 09 Oct 2025 14:51:12 +0000
Message-ID: <450329.patch.533966918b38@nixpkgs.nixlore.dev>
In-Reply-To: <450329@nixpkgs.nixlore.dev>
References: <450329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450329/commits/533966918b38be45707799bd35480f15af52abd3
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake 3.31 removed support for cmake_minimum_required < 3.5.
Update to 3.10 to avoid deprecation warnings.

Fixes #450274
---
 pkgs/by-name/xs/xss-lock/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 4e8931f6e068..b1294c8863b0 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation {
     sha256 = "040nqgfh564frvqkrkmak3x3h0yadz6kzk81jkfvd9vd20a9drh7";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
