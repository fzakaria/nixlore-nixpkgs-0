From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] blogc: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:33 +0000
Message-ID: <600694.patch.1bfe1fcf8c1f@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/1bfe1fcf8c1ffd714a88f44dfd4c65b9d8b5d448
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blogc/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/blogc/package.nix b/pkgs/by-name/bl/blogc/package.nix
index 6d03c9925e5e..85e836a208d7 100644
--- a/pkgs/by-name/bl/blogc/package.nix
+++ b/pkgs/by-name/bl/blogc/package.nix
@@ -20,17 +20,19 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-YAwGgV5Vllz8JlIASbGIkdRzpciQbgPiXl5DjiSEJyE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-  ];
-
-  buildInputs = [
     ronn
-    git
-    cmocka
   ];
 
+  nativeCheckInputs = [ git ];
+
+  checkInputs = [ cmocka ];
+
   configureFlags = [
     "--enable-git-receiver"
     "--enable-make"
