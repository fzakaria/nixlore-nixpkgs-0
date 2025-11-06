From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capypdf: fix build on darwin
Date: Thu, 06 Nov 2025 09:15:29 +0000
Message-ID: <459088.patch.b4b61822fa6a@nixpkgs.nixlore.dev>
In-Reply-To: <459088@nixpkgs.nixlore.dev>
References: <459088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459088/commits/b4b61822fa6a5b72d4a657e57e0d189581d0a3f4
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capypdf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/capypdf/package.nix b/pkgs/by-name/ca/capypdf/package.nix
index 51f3a492ae3a..3ddff2102dc8 100644
--- a/pkgs/by-name/ca/capypdf/package.nix
+++ b/pkgs/by-name/ca/capypdf/package.nix
@@ -11,6 +11,7 @@
   libpng,
   libtiff,
   zlib,
+  darwinMinVersionHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,7 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libtiff
     zlib
-  ];
+  ]
+  # error: 'to_chars' is unavailable: introduced in macOS 13.3
+  ++ lib.optional stdenv.hostPlatform.isDarwin (darwinMinVersionHook "13.3");
 
   meta = {
     description = "Fully color managed PDF generation library";
