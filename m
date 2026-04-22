From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdfs: fix Darwin build by setting CFLAGS=-std=gnu17
Date: Wed, 22 Apr 2026 22:41:36 +0000
Message-ID: <512572.patch.7f9288e33fad@nixpkgs.nixlore.dev>
In-Reply-To: <512572@nixpkgs.nixlore.dev>
References: <512572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512572/commits/7f9288e33fadb40837a9c8c8d67753e664820bbd
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdfs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wd/wdfs/package.nix b/pkgs/by-name/wd/wdfs/package.nix
index 5afcb7de209e..073acd4ac0b2 100644
--- a/pkgs/by-name/wd/wdfs/package.nix
+++ b/pkgs/by-name/wd/wdfs/package.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     neon
   ];
 
+  # autoconf 2.72 sets the C standard to C23 but not all compilers are ready for that
+  configureFlags = [
+    "CFLAGS=-std=gnu17"
+  ];
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Fix the build on macOS with macFUSE installed. Needs autoreconfHook to
     # take effect.
