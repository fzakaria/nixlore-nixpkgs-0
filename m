From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/45] routino: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:37:07 +0000
Message-ID: <492165.patch.044366e19ae4@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/044366e19ae4e4c7bb00fd9e2155557d6bae4712
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routino/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/routino/package.nix b/pkgs/by-name/ro/routino/package.nix
index 1eca5a57a1f9..f237c5246024 100644
--- a/pkgs/by-name/ro/routino/package.nix
+++ b/pkgs/by-name/ro/routino/package.nix
@@ -46,7 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  CLANG = lib.optionalString stdenv.cc.isClang "1";
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    CLANG = "1";
+  };
 
   makeFlags = [ "prefix=$(out)" ];
 
