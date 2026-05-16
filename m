From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] supertuxkart: unbundle libsquish
Date: Sat, 16 May 2026 12:51:31 +0000
Message-ID: <520901.patch.c4319bf66dad@nixpkgs.nixlore.dev>
In-Reply-To: <520901@nixpkgs.nixlore.dev>
References: <520901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520901/commits/c4319bf66dadb7dd64cdcab5a64137b867548380
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertuxkart/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
index 211457f32e7d..cb3ec3a73ead 100644
--- a/pkgs/by-name/su/supertuxkart/package.nix
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -23,6 +23,7 @@
   libopenglrecorder,
   sqlite,
   libsamplerate,
+  libsquish,
   shaderc,
   nix-update-script,
   serverOnly ? false,
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     mcpp
     angelscript
     sqlite
+    libsquish
   ]
   ++ lib.optionals (!serverOnly) (
     [
@@ -167,16 +169,13 @@ stdenv.mkDerivation (finalAttrs: {
       # archaic Makefiles, too complicated to switch to.
       "irrlicht"
 
-      # Not packaged to this date
-      "libsquish"
-
-      # Not packaged to this date
+      # No USE_SYSTEM_SHEENBIDI flag upstream
       "sheenbidi"
 
-      # Not packaged to this date
+      # No USE_SYSTEM_TINYGETTEXT flag upstream
       "tinygettext"
 
-      # Not packaged to this date (needed on Darwin)
+      # Used on Darwin as a static OpenAL replacement (USE_MOJOAL=ON by default on Apple)
       "mojoal"
     ];
   };
