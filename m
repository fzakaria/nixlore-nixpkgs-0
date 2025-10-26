From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] surge-XT: use finalAttrs pattern
Date: Sun, 26 Oct 2025 16:00:44 +0000
Message-ID: <455919.patch.b47d697f73b2@nixpkgs.nixlore.dev>
In-Reply-To: <455919@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919/commits/b47d697f73b22a072ed07e81b60418578024bbc2
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surge-XT/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index f4f36c8c1e67..30545719a680 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -15,14 +15,14 @@
   libXrandr,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "surge-XT";
   version = "1.3.4";
 
   src = fetchFromGitHub {
     owner = "surge-synthesizer";
     repo = "surge";
-    tag = "release_xt_${version}";
+    tag = "release_xt_${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
   };
@@ -82,4 +82,4 @@ stdenv.mkDerivation rec {
       mrtnvgr
     ];
   };
-}
+})
