From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpm: use lib.withFeature instead of manual if else
Date: Thu, 22 Jan 2026 13:49:14 +0000
Message-ID: <482686.patch.1b123f9fce9d@nixpkgs.nixlore.dev>
In-Reply-To: <482686@nixpkgs.nixlore.dev>
References: <482686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482686/commits/1b123f9fce9d4582fc56fea556916b8a5bd18b22
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpm/package.nix b/pkgs/by-name/gp/gpm/package.nix
index 3ab2e882b896..6da949bbd575 100644
--- a/pkgs/by-name/gp/gpm/package.nix
+++ b/pkgs/by-name/gp/gpm/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
   configureFlags = [
     "--sysconfdir=/etc"
     "--localstatedir=/var"
-    (if withNcurses then "--with-curses" else "--without-curses")
+    (lib.withFeature withNcurses "curses")
     # The code won't compile in c23 mode.
     # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
     "CFLAGS=-std=gnu17"
