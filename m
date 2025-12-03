From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ansifilter: use --replace-fail in gzip substitution
Date: Wed, 03 Dec 2025 09:50:04 +0000
Message-ID: <467425.patch.cd3e8961a6a1@nixpkgs.nixlore.dev>
In-Reply-To: <467425@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425/commits/cd3e8961a6a1fa253460d15e1f64087d394fb187
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 7a039987eb8a..11a138863a79 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # avoid timestamp non-determinism with '-n'
-    substituteInPlace makefile --replace 'gzip -9f' 'gzip -9nf'
+    substituteInPlace makefile --replace-fail 'gzip -9f' 'gzip -9nf'
   '';
 
   makeFlags = [
