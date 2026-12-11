From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gcal: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:35:34 +0000
Message-ID: <600704.patch.481a06f5b9ec@nixpkgs.nixlore.dev>
In-Reply-To: <600704@nixpkgs.nixlore.dev>
References: <600704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600704/commits/481a06f5b9ec66440ccbf97c7153f66e305d0c62
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcal/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcal/package.nix b/pkgs/by-name/gc/gcal/package.nix
index 948806db441e..318ff04d8e1c 100644
--- a/pkgs/by-name/gc/gcal/package.nix
+++ b/pkgs/by-name/gc/gcal/package.nix
@@ -31,11 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  buildInputs = [ ncurses ] ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    ncurses
+    check # Required by configure, not only by the tests
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
 
   nativeBuildInputs = [
     pkg-config
-    check
   ];
 
   doCheck = true;
