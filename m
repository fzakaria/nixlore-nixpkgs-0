From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmlcxx: fix build with C++20 allocator
Date: Sat, 07 Nov 2026 16:14:03 +0000
Message-ID: <584553.patch.e391db5f9fde@nixpkgs.nixlore.dev>
In-Reply-To: <584553@nixpkgs.nixlore.dev>
References: <584553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584553/commits/e391db5f9fde8ff26a5d04185fca2edbd564881c
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ht/htmlcxx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ht/htmlcxx/package.nix b/pkgs/by-name/ht/htmlcxx/package.nix
index 49e1e32e615f..27266cf94378 100644
--- a/pkgs/by-name/ht/htmlcxx/package.nix
+++ b/pkgs/by-name/ht/htmlcxx/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./c++17.patch
   ];
 
+  postPatch = ''
+    substituteInPlace html/tree.h --replace-fail "allocate(1,0)" "allocate(1)"
+  '';
+
   meta = {
     homepage = "https://htmlcxx.sourceforge.net/";
     description = "Simple non-validating css1 and html parser for C++";
