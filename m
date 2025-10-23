From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niftyreg: fix build with cmake4
Date: Thu, 23 Oct 2025 14:48:56 +0000
Message-ID: <454932.patch.5154bca56e9a@nixpkgs.nixlore.dev>
In-Reply-To: <454932@nixpkgs.nixlore.dev>
References: <454932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454932/commits/5154bca56e9a68d60c64cc7918b07133733f4f6a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niftyreg/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/niftyreg/package.nix b/pkgs/by-name/ni/niftyreg/package.nix
index f71fa0132586..3f981df10c2d 100644
--- a/pkgs/by-name/ni/niftyreg/package.nix
+++ b/pkgs/by-name/ni/niftyreg/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     homepage = "http://cmictig.cs.ucl.ac.uk/wiki/index.php/NiftyReg";
     description = "Medical image registration software";
