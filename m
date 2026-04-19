From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdrdao: fix missing `iconv` on Darwin
Date: Sun, 19 Apr 2026 23:08:49 +0000
Message-ID: <511591.patch.4d02b0a2fdd7@nixpkgs.nixlore.dev>
In-Reply-To: <511591@nixpkgs.nixlore.dev>
References: <511591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511591/commits/4d02b0a2fdd72e3a6ec9fbf9881b6e81d40fac47
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrdao/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdrdao/package.nix b/pkgs/by-name/cd/cdrdao/package.nix
index ca316c70d5a9..7267728d18ab 100644
--- a/pkgs/by-name/cd/cdrdao/package.nix
+++ b/pkgs/by-name/cd/cdrdao/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   libiconv,
@@ -40,6 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     libao
   ];
 
+  env = {
+    am_cv_func_iconv_works = "yes";
+  };
+
   hardeningDisable = [ "format" ];
 
   # we have glibc/include/linux as a symlink to the kernel headers,
