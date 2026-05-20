From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gtk-gnutella: remove old malloc configure flag
Date: Wed, 20 May 2026 23:59:39 +0000
Message-ID: <522424.patch.777ffa2be349@nixpkgs.nixlore.dev>
In-Reply-To: <522424@nixpkgs.nixlore.dev>
References: <522424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522424/commits/777ffa2be349b418a4fd237ac88fde89118861ef
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could have been removed when updating to 1.2.2.
---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
index c5a0f2a989b6..08127075b409 100644
--- a/pkgs/by-name/gt/gtk-gnutella/package.nix
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   configureScript = "./build.sh";
   configureFlags = [
     "--configure-only"
-    # See https://sourceforge.net/p/gtk-gnutella/bugs/555/
-    "--disable-malloc"
   ]
   ++ lib.optionals (!enableGui) [
     "--topless"
