From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libev: Enable cross-build for mingw
Date: Mon, 02 Feb 2026 19:43:07 +0000
Message-ID: <486364.patch.25eeefb7d1d8@nixpkgs.nixlore.dev>
In-Reply-To: <486364@nixpkgs.nixlore.dev>
References: <486364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486364/commits/25eeefb7d1d89bc19d23135e45ac37258fc8c3f7
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libev/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libev/package.nix b/pkgs/by-name/li/libev/package.nix
index 86462cc5380f..d92fac702b70 100644
--- a/pkgs/by-name/li/libev/package.nix
+++ b/pkgs/by-name/li/libev/package.nix
@@ -36,7 +36,11 @@ stdenv.mkDerivation rec {
 
   makeFlags =
     # doing this in configureFlags causes configure to fail
-    lib.optional (!static && stdenv.hostPlatform.isCygwin) "LDFLAGS=-no-undefined";
+    (lib.optional (!static && stdenv.hostPlatform.isCygwin) "LDFLAGS+=-no-undefined")
+    ++ (lib.optionals (!static && stdenv.hostPlatform.isWindows) [
+      "LDFLAGS+=-no-undefined"
+      "LDFLAGS+=-lws2_32"
+    ]);
 
   meta = {
     description = "High-performance event loop/event model with lots of features";
