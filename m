From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salmon: fix broken build
Date: Sat, 07 Mar 2026 20:19:13 +0000
Message-ID: <497683.patch.0c02b435abe8@nixpkgs.nixlore.dev>
In-Reply-To: <497683@nixpkgs.nixlore.dev>
References: <497683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497683/commits/0c02b435abe87aa3730702e570c12102cd79bc36
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- find boost fix
- template-body ERR -> WARN
---
 pkgs/by-name/sa/salmon/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
index ad1ed4fd5620..8a8ac59633b4 100644
--- a/pkgs/by-name/sa/salmon/package.nix
+++ b/pkgs/by-name/sa/salmon/package.nix
@@ -41,7 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./fetch-pufferfish.patch
   ];
 
-  postPatch = "patchShebangs .";
+  postPatch = ''
+    patchShebangs .
+    sed -i '1a cmake_policy(SET CMP0167 NEW)' CMakeLists.txt
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=template-body";
 
   buildInputs = [
     (boost.override {
