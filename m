From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/49] thttpd: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Fri, 30 Jan 2026 22:11:34 +0000
Message-ID: <485484.patch.6c3e41f9f389@nixpkgs.nixlore.dev>
In-Reply-To: <485484@nixpkgs.nixlore.dev>
References: <485484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485484/commits/6c3e41f9f38991b0fcb386ec7cbaa3cb5a13426c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thttpd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thttpd/package.nix b/pkgs/by-name/th/thttpd/package.nix
index 0b41027b0926..d6cccdf080e1 100644
--- a/pkgs/by-name/th/thttpd/package.nix
+++ b/pkgs/by-name/th/thttpd/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   # Work around failures with GCC 14, upstream is inactive unfortunately
   # https://gcc.gnu.org/gcc-14/porting_to.html#warnings-as-errors
-  NIX_CFLAGS_COMPILE = [
+  env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=implicit-int"
     "-Wno-error=implicit-function-declaration"
   ];
