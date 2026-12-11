From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] duo-unix: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:41:41 +0000
Message-ID: <600708.patch.7b8dd8736a62@nixpkgs.nixlore.dev>
In-Reply-To: <600708@nixpkgs.nixlore.dev>
References: <600708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600708/commits/7b8dd8736a62f5841c938822ecde747abaa6f618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duo-unix/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/du/duo-unix/package.nix b/pkgs/by-name/du/duo-unix/package.nix
index f63ac67da39b..ebd5ee6a6da1 100644
--- a/pkgs/by-name/du/duo-unix/package.nix
+++ b/pkgs/by-name/du/duo-unix/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   pam,
   openssl,
   zlib,
@@ -16,7 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-t7MBY4P0Nz4m3FZv7LlOe4uX632bVGR9zKNyeQAYwD4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of duo_unix_support.sh
     pam
     openssl
     zlib
