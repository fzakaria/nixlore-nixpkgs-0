From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzra: fix build with cmake4
Date: Tue, 21 Oct 2025 22:49:32 +0000
Message-ID: <454380.patch.b14dc913cda7@nixpkgs.nixlore.dev>
In-Reply-To: <454380@nixpkgs.nixlore.dev>
References: <454380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454380/commits/b14dc913cda785a4c3921dd7efbc4a0832852684
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzra/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libzra/package.nix b/pkgs/by-name/li/libzra/package.nix
index 17669909a5ca..6f4dd78693e2 100644
--- a/pkgs/by-name/li/libzra/package.nix
+++ b/pkgs/by-name/li/libzra/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation {
   # in submodule dev as of 1.4.7
   postPatch = ''
     (cd submodule/zstd && patch -Np1 < ${./fix-pkg-config.patch})
+
+    substituteInPlace submodule/zstd/build/cmake/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.9 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   meta = with lib; {
