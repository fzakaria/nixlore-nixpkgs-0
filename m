From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] softether: fix build with gcc15
Date: Thu, 26 Mar 2026 20:56:01 +0000
Message-ID: <503851.patch.768632bd86ab@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/768632bd86abf4869981fca42875728f55f5081a
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softether/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
index e01d86549033..ac3a60810c37 100644
--- a/pkgs/by-name/so/softether/package.nix
+++ b/pkgs/by-name/so/softether/package.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-incompatible-pointer-types"
     "-Wno-implicit-function-declaration"
+
+    # Fix build with gcc15 (-std=gnu23)
+    "-std=gnu17"
+
   ];
 
   meta = {
