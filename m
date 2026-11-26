From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] btfdump: use finalAttrs
Date: Thu, 26 Nov 2026 15:35:43 +0000
Message-ID: <593692.patch.9aa191755731@nixpkgs.nixlore.dev>
In-Reply-To: <593692@nixpkgs.nixlore.dev>
References: <593692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593692/commits/9aa1917557310ecd6e11b8a368ecaa389aed2fbe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btfdump/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bt/btfdump/package.nix b/pkgs/by-name/bt/btfdump/package.nix
index f7b97a1c6d83..892e95a8acc3 100644
--- a/pkgs/by-name/bt/btfdump/package.nix
+++ b/pkgs/by-name/bt/btfdump/package.nix
@@ -9,12 +9,12 @@
   libxml2,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "btfdump";
   version = "0.0.4";
 
   src = fetchCrate {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-iLYGFXB4goiY7eJXXBhX9Y1TOltsW40ogeBhvTV2NvU=";
   };
 
@@ -27,4 +27,4 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
