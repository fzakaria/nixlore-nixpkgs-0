From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dragonflydb: unpin automake116x
Date: Sun, 13 Sep 2026 15:02:20 +0000
Message-ID: <562910.patch.d440ab26a9b6@nixpkgs.nixlore.dev>
In-Reply-To: <562910@nixpkgs.nixlore.dev>
References: <562910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562910/commits/d440ab26a9b6001bd0e7773e7cf633f284870cab
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dragonflydb builds fine with the latest automake now, so there's no
reason to keep it pinned. this helps reduce pinning of old tool
versions.

we do not actually use this package, but to our surprise, this actually
seems to *fix* the build? building dragonflydb on current master seems
to fail, while it no longer does after this change. we do not know
precisely why, but this seems to be a strict improvement then.
---
 pkgs/by-name/dr/dragonflydb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
index 4d9f71ac3f4e..44b10952c423 100644
--- a/pkgs/by-name/dr/dragonflydb/package.nix
+++ b/pkgs/by-name/dr/dragonflydb/package.nix
@@ -28,7 +28,7 @@
   # Build tools
   autoconf,
   autoconf-archive,
-  automake116x,
+  automake,
   bison,
   cmake,
   gcc-unwrapped,
@@ -223,7 +223,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoconf
     autoconf-archive
-    automake116x
+    automake
     bison
     cmake
     ninja
