From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] atop: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:23:09 +0000
Message-ID: <516135.patch.e321f881844c@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/e321f881844c7c85ac3419e6392f1e419f072c6f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atop/package.nix b/pkgs/by-name/at/atop/package.nix
index 0463c91245ea..caf8f9bebfa8 100644
--- a/pkgs/by-name/at/atop/package.nix
+++ b/pkgs/by-name/at/atop/package.nix
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
       findutils=${findutils} systemd=${systemd} substituteAllInPlace "$f"
     done
 
-    substituteInPlace Makefile --replace 'chown' 'true'
-    substituteInPlace Makefile --replace 'chmod 04711' 'chmod 0711'
+    substituteInPlace Makefile --replace-fail 'chown' 'true'
+    substituteInPlace Makefile --replace-fail 'chmod 04711' 'chmod 0711'
   '';
 
   preInstall = ''
