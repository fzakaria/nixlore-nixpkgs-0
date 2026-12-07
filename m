From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] justbuild: move libraries to buildInputs
Date: Mon, 07 Dec 2026 13:48:57 +0000
Message-ID: <598771.patch.a9aef4d4e751@nixpkgs.nixlore.dev>
In-Reply-To: <598771@nixpkgs.nixlore.dev>
References: <598771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598771/commits/a9aef4d4e751c8d7ea3cd536c15a7dd70da6c9c2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just and just-mr build against these libraries, so they belong in
buildInputs. In native builds, pkg-config only found them in
nativeBuildInputs because strictDeps is disabled.
---
 pkgs/by-name/ju/justbuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index a8b32e3521ee..4acdd53535b2 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -64,7 +64,9 @@ stdenv.mkDerivation rec {
 
     # Converts the man pages
     pandoc
+  ];
 
+  buildInputs = [
     # Dependencies of just
     cli11
     fmt
@@ -74,9 +76,7 @@ stdenv.mkDerivation rec {
     # Dependencies of the compiled just-mr
     curl
     libarchive
-  ];
 
-  buildInputs = [
     grpc
     libgit2
     openssl
