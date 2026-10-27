From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: enable structuredAttrs
Date: Tue, 27 Oct 2026 17:58:24 +0000
Message-ID: <579737.patch.52a3094c95ba@nixpkgs.nixlore.dev>
In-Reply-To: <579737@nixpkgs.nixlore.dev>
References: <579737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579737/commits/52a3094c95bacf1d41ec5ac11c82d4cd472f618a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-db/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index 080978cc0302..e71caafac480 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdtmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     "--with-pager=less"
+    "--with-sections=1 n l 8 3 0 2 5 4 9 6 7"
   ]
   ++ lib.optionals util-linuxMinimal.hasCol [
     "--with-col=${util-linuxMinimal}/bin/col"
@@ -103,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     ./bootstrap --no-git --gnulib-srcdir=${gnulib} --gen
-    configureFlagsArray+=("--with-sections=1 n l 8 3 0 2 5 4 9 6 7")
   '';
 
   postInstall = ''
@@ -140,6 +140,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://man-db.nongnu.org";
     description = "Implementation of the standard Unix documentation system accessed using the man command";
