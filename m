From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgpt: 2.10.0 -> 2.11.0
Date: Tue, 19 Aug 2025 17:00:29 +0000
Message-ID: <435045.patch.223d8c24a87d@nixpkgs.nixlore.dev>
In-Reply-To: <435045@nixpkgs.nixlore.dev>
References: <435045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435045/commits/223d8c24a87d54579b4ff709499ffa8b17e8734c
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aandrew-me/tgpt/releases/tag/v2.11.0

Diff: https://github.com/aandrew-me/tgpt/compare/v2.10.0...v2.11.0
---
 pkgs/by-name/tg/tgpt/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index 9917e4cac5ca..1ba0cd0f7a23 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -2,20 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  libX11,
 }:
 
 buildGoModule rec {
   pname = "tgpt";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "tgpt";
     tag = "v${version}";
-    hash = "sha256-q7dod5kKvKny4Zht6KpHpRa7N9Je+tmKVyn9PEde/+c=";
+    hash = "sha256-mEzTvurjG/58qgNtJie7Iy6rSkiu2VbDIu1MiyrcEyo=";
   };
 
-  vendorHash = "sha256-hPbvzhYHOxytQs3NkSVaZhFH0TbOlr4U/QiH+vemTrc=";
+  vendorHash = "sha256-Xilu4wzDkwf15LmVH0Pkk91/nDisUu66aPP0JvT4ldo=";
+
+  buildInputs = [ libX11 ];
 
   ldflags = [
     "-s"
