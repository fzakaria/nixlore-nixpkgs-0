From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apbs: fix cmake build on darwin
Date: Sat, 16 May 2026 10:20:13 +0000
Message-ID: <520797.patch.efc57534c85b@nixpkgs.nixlore.dev>
In-Reply-To: <520797@nixpkgs.nixlore.dev>
References: <520797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520797/commits/efc57534c85ba2fb1c36e82fe57fb40c34ac1d18
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apbs/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
index 4a7a06f18292..1b367e4fd744 100644
--- a/pkgs/by-name/ap/apbs/package.nix
+++ b/pkgs/by-name/ap/apbs/package.nix
@@ -27,8 +27,10 @@ let
       cmake
     ];
 
-    # Required for gcc-15 compatibility
-    env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+    env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+      # Required for gcc-15 compatibility
+      NIX_CFLAGS_COMPILE = "-std=gnu17";
+    };
 
     cmakeFlags = [
       "-DBLAS_LIBRARIES=${blas}/lib"
