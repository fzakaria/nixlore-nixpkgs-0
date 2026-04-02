From: "S" <195176069+jqssun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] img4lib: add darwin support
Date: Thu, 02 Apr 2026 10:24:43 +0000
Message-ID: <505976.patch.bf8227e0b09b@nixpkgs.nixlore.dev>
In-Reply-To: <505976@nixpkgs.nixlore.dev>
References: <505976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505976/commits/bf8227e0b09b82d8a605cec4c9b1f9feafc82a46
X-GitHub-Login: jqssun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img4lib/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/img4lib/package.nix b/pkgs/by-name/im/img4lib/package.nix
index 6e66b62d5103..df2511ab5066 100644
--- a/pkgs/by-name/im/img4lib/package.nix
+++ b/pkgs/by-name/im/img4lib/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   lzfse,
+  gcc,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "img4lib";
@@ -17,9 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xCWovBJ9cxT17u1uo+aUQnxDoYFQXYy9Qer0mD45aOU=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs =
+    [ pkg-config ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin gcc;
 
   buildInputs = [
     lzfse
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     # No licensing information available
     # https://github.com/xerub/img4lib/issues/14
     license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ onny ];
     mainProgram = "img4";
   };
