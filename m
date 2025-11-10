From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] couchdb3: fix aarch64-darwin build
Date: Mon, 10 Nov 2025 01:02:26 +0000
Message-ID: <460210.patch.77e74d5f80c5@nixpkgs.nixlore.dev>
In-Reply-To: <460210@nixpkgs.nixlore.dev>
References: <460210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460210/commits/77e74d5f80c55c3da4ef1c2d88e194284371dc3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/couchdb/3.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/couchdb/3.nix b/pkgs/servers/http/couchdb/3.nix
index 41ba00b16ebd..a83ce7727d5b 100644
--- a/pkgs/servers/http/couchdb/3.nix
+++ b/pkgs/servers/http/couchdb/3.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation rec {
     "release"
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-error=implicit-function-declaration"
+    ]
+  );
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out
@@ -65,6 +71,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     maintainers = [ ];
-    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }
