From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] jemalloc: patch shebang for jeprof
Date: Thu, 17 Sep 2026 10:09:29 +0000
Message-ID: <564161.patch.966348569c7b@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/966348569c7b485698674894c7cfef49974d42c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jemalloc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 4c353c3617aa..8d707c84581f 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   autoreconfHook,
   bashNonInteractive,
+  perl,
   # By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
   # then stops downstream builds (mariadb in particular) from detecting it. This
   # option should remove the prefix and give us a working jemalloc.
@@ -79,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bashNonInteractive
+    perl
   ];
 
   strictDeps = true;
