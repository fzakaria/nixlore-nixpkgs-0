From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] romdirfs: fix build with cmake4
Date: Fri, 24 Oct 2025 04:00:21 +0000
Message-ID: <455119.patch.58db6be1d8d7@nixpkgs.nixlore.dev>
In-Reply-To: <455119@nixpkgs.nixlore.dev>
References: <455119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455119/commits/58db6be1d8d74ca0b181ae90dd277cde9b8736e2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/romdirfs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ro/romdirfs/package.nix b/pkgs/by-name/ro/romdirfs/package.nix
index 00b6543cc1ac..11ef69a039e6 100644
--- a/pkgs/by-name/ro/romdirfs/package.nix
+++ b/pkgs/by-name/ro/romdirfs/package.nix
@@ -24,6 +24,11 @@ gccStdenv.mkDerivation rec {
   ];
   buildInputs = [ fuse ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     description = "FUSE for access Playstation 2 IOP IOPRP images and BIOS dumps";
     homepage = "https://github.com/mlafeldt/romdirfs";
