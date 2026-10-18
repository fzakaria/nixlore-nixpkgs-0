From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aegisub: use boost with icu support on darwin
Date: Sun, 18 Oct 2026 00:49:57 +0000
Message-ID: <575452.patch.2af5dd3c43c6@nixpkgs.nixlore.dev>
In-Reply-To: <575452@nixpkgs.nixlore.dev>
References: <575452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575452/commits/2af5dd3c43c617585fe7c422ea14dba927f5c5bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aegisub/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 8898c3aacc63..1c34d2e2df45 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -41,6 +41,8 @@
 
 let
   luajit' = luajit.override { enable52Compat = true; };
+  boost' =
+    if stdenv.hostPlatform.isDarwin then boost.override { extraB2Args = [ "cxxstd=17" ]; } else boost;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    boost'
     expat
     ffmpeg
     ffms
