From: "anntnzrb" <anntnzrb@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioping: 1.2 -> 1.3
Date: Tue, 09 Dec 2025 04:35:46 +0000
Message-ID: <469179.patch.1d7df593f8d1@nixpkgs.nixlore.dev>
In-Reply-To: <469179@nixpkgs.nixlore.dev>
References: <469179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469179/commits/1d7df593f8d15198b8c491ed28ea1abc9f1004a4
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove netdata patch that was never merged upstream (PR #41 was closed)
and no longer applies to v1.3.

https://github.com/koct9i/ioping/releases/tag/v1.3
---
 pkgs/by-name/io/ioping/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/io/ioping/package.nix b/pkgs/by-name/io/ioping/package.nix
index a228153ae4ef..dedfc94dce91 100644
--- a/pkgs/by-name/io/ioping/package.nix
+++ b/pkgs/by-name/io/ioping/package.nix
@@ -2,28 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ioping";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "koct9i";
     repo = "ioping";
     rev = "v${version}";
-    sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
+    hash = "sha256-9lJEjns8ttjgI52ZXeWgL77GMd7o7IvefBJ5UH9y9ks=";
   };
 
-  patches = [
-    # add netdata support: https://github.com/koct9i/ioping/pull/41
-    (fetchpatch {
-      url = "https://github.com/koct9i/ioping/commit/e7b818457ddb952cbcc13ae732ba0328f6eb73b3.patch";
-      sha256 = "122ivp4rqsnjszjfn33z8li6glcjhy7689bgipi8cgs5q55j99gf";
-    })
-  ];
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with lib; {
