From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: fix evaluation on non-Linux platforms
Date: Sat, 05 Dec 2026 01:03:15 +0000
Message-ID: <597744.patch.765b4bb73e45@nixpkgs.nixlore.dev>
In-Reply-To: <597744@nixpkgs.nixlore.dev>
References: <597744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597744/commits/765b4bb73e45571e89f7443f02eadeb5f6fc15c1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: whispers <whispersofthedawn@duck.com>
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ma/man-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index a8ef214f24fa..f29030ca7a7f 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -59,11 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libpipeline
-    libseccomp
     gdbm
-    groff
+    groff # (Yes, 'groff' is both native and build input)
     libiconv'
-  ]; # (Yes, 'groff' is both native and build input)
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libseccomp) [ libseccomp ];
   nativeCheckInputs = [ libiconv' ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
 
   patches = [
