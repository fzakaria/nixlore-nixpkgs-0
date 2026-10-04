From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: fix build with GCC 16
Date: Sun, 04 Oct 2026 00:11:15 +0000
Message-ID: <570002.patch.71f6371a79b1@nixpkgs.nixlore.dev>
In-Reply-To: <570002@nixpkgs.nixlore.dev>
References: <570002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570002/commits/71f6371a79b1406269c73d2eea2bd39fd92c3bd8
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grass/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gr/grass/package.nix b/pkgs/by-name/gr/grass/package.nix
index e90f554e1c1c..6267713cb824 100644
--- a/pkgs/by-name/gr/grass/package.nix
+++ b/pkgs/by-name/gr/grass/package.nix
@@ -95,6 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  # GCC 16 defaults to -std=gnu++20, under which autoconf's C++11 conformance probe fails to compile
+  # and falls back to CXX="g++ -std=gnu++11". That is too old for PDAL's headers, which needs C++17
+  # so configure's PDAL link test fails with "Unable to locate suitable (>=1.7.1) PDAL library".
+  env.CXXFLAGS = "-std=gnu++17";
+
   configureFlags = [
     "--with-blas"
     "--with-cairo-ldflags=-lfontconfig"
