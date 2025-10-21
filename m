From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] genmap: fix build with cmake4
Date: Tue, 21 Oct 2025 12:33:49 +0000
Message-ID: <454191.patch.1f6015f6ee0b@nixpkgs.nixlore.dev>
In-Reply-To: <454191@nixpkgs.nixlore.dev>
References: <454191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454191/commits/1f6015f6ee0b8ab7c51988c83b7236fc79d47160
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genmap/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ge/genmap/package.nix b/pkgs/by-name/ge/genmap/package.nix
index 10b4a96589b7..1c26feb1209a 100644
--- a/pkgs/by-name/ge/genmap/package.nix
+++ b/pkgs/by-name/ge/genmap/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
     echo > benchmarks/CMakeLists.txt
   '';
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 3.0.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = {
     description = "Ultra-fast computation of genome mappability";
     mainProgram = "genmap";
