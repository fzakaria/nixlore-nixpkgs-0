From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {libcss, libdom}: set propagatedBuildInputs
Date: Fri, 01 May 2026 09:03:04 +0000
Message-ID: <515347.patch.b8178f50daa0@nixpkgs.nixlore.dev>
In-Reply-To: <515347@nixpkgs.nixlore.dev>
References: <515347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515347/commits/b8178f50daa0dcab133a89c7c1c5cb78bcccb719
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated *.pc files list these libs in Requires, so propagate them.
This avoids repeating the same dependencies in every consumer.
---
 pkgs/by-name/li/libcss/package.nix | 3 +++
 pkgs/by-name/li/libdom/package.nix | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcss/package.nix b/pkgs/by-name/li/libcss/package.nix
index 75c1edbe4f5c..54c0ce25bb31 100644
--- a/pkgs/by-name/li/libcss/package.nix
+++ b/pkgs/by-name/li/libcss/package.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     perl
     netsurf-buildsystem
+  ];
+
+  propagatedBuildInputs = [
     libparserutils
     libwapcaplet
   ];
diff --git a/pkgs/by-name/li/libdom/package.nix b/pkgs/by-name/li/libdom/package.nix
index 7ac4118e676e..7022a9c21add 100644
--- a/pkgs/by-name/li/libdom/package.nix
+++ b/pkgs/by-name/li/libdom/package.nix
@@ -35,8 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     expat
     netsurf-buildsystem
-    libhubbub
     libparserutils
+  ];
+
+  propagatedBuildInputs = [
+    libhubbub
     libwapcaplet
   ];
 
