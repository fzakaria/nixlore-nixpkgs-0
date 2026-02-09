From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/51] stargate-libcds: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:54 +0000
Message-ID: <488870.patch.a5c337dfc811@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/a5c337dfc811cf6bb4808267e4f91c53a426ac44
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stargate-libcds/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stargate-libcds/package.nix b/pkgs/by-name/st/stargate-libcds/package.nix
index cf6f94c8295a..42db1ef96a83 100644
--- a/pkgs/by-name/st/stargate-libcds/package.nix
+++ b/pkgs/by-name/st/stargate-libcds/package.nix
@@ -17,7 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # Fix 'error: unrecognized command line option' in platforms other than x86
-  PLAT_FLAGS = lib.optionalString stdenv.hostPlatform.isx86_64 "-mfpmath=sse -mssse3";
+  env = lib.optionalAttrs stdenv.hostPlatform.isx86_64 {
+    PLAT_FLAGS = toString [
+      "-mfpmath=sse"
+      "-mssse3"
+    ];
+  };
 
   patches = [
     # Remove unnecessary tests (valgrind, coverage)
