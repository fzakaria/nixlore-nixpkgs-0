From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: disable tests on darwin
Date: Sat, 24 Oct 2026 16:33:27 +0000
Message-ID: <578376.patch.ebd9ce4018af@nixpkgs.nixlore.dev>
In-Reply-To: <578376@nixpkgs.nixlore.dev>
References: <578376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578376/commits/ebd9ce4018af006c8212e51187ad877e6aba5f3f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very tired on having to restart it many times on every rebuild.
We don't seem to have energy to really fix it,
and it's surely not worth blocking everything on man tests.

(cherry picked from commit 1ddaaca45833847a25e0344387b31953c9ae7570)
---
 pkgs/by-name/ma/man-db/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 0277e5e7e043..080978cc0302 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -129,8 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   doCheck =
-    !stdenv.hostPlatform.isMusl # iconv binary
-  ;
+    with stdenv.hostPlatform;
+    !isMusl # iconv binary
+    && !isDarwin;
 
   passthru = {
     tests = {
