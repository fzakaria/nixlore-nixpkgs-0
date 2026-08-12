From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: make array-bounds non-fatal for gcc 16
Date: Wed, 12 Aug 2026 17:43:48 +0000
Message-ID: <551961.patch.81a876d81856@nixpkgs.nixlore.dev>
In-Reply-To: <551961@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961/commits/81a876d81856d9a59b66a4e7e3a3e897d1179293
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 fails due to what is ostensibly an out-of-bounds read, but it is
introduced by GCC's own optimizations; building with -O0 or -fno-inline
does not trigger a failure. Possibly related GCC bug:
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197

example build failure: https://hydra.nixos.org/build/339161854/log
---
 pkgs/by-name/_7/_7zz/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index 5c087e4600d4..9cd7131f7724 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -71,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
+    [
+      # GCC 16 fails due to what is ostensibly an out-of-bounds read, but it is
+      # introduced by GCC's own optimizations; building with -O0 or -fno-inline
+      # does not trigger a failure. Possibly related GCC bug:
+      # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
+      "-Wno-error=array-bounds"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "-Wno-deprecated-copy-dtor"
     ]
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
