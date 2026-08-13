From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] timidity: cleanup, fix on darwin
Date: Thu, 13 Aug 2026 21:07:29 +0000
Message-ID: <552424.patch.e9aca80b5b9c@nixpkgs.nixlore.dev>
In-Reply-To: <552424@nixpkgs.nixlore.dev>
References: <552424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552424/commits/e9aca80b5b9c9dab8ec4727b89c09c6f479b7d02
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timidity/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ti/timidity/package.nix b/pkgs/by-name/ti/timidity/package.nix
index c346a9eeec90..f70fbcb6931a 100644
--- a/pkgs/by-name/ti/timidity/package.nix
+++ b/pkgs/by-name/ti/timidity/package.nix
@@ -14,13 +14,16 @@
   libvorbis,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "timidity";
   version = "2.15.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
-    url = "mirror://sourceforge/timidity/TiMidity++-${version}.tar.bz2";
-    sha256 = "1xf8n6dqzvi6nr2asags12ijbj1lwk1hgl3s27vm2szib8ww07qn";
+    url = "mirror://sourceforge/timidity/TiMidity++-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-Fh/AOVrxa1H3EXrQB8PkNMglowj6Ka1Etibuj5uxyPU=";
   };
 
   patches = [
@@ -63,7 +66,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--enable-ncurses"
-    ("--enable-audio=" + builtins.concatStringsSep "," enabledOutputModes)
+    ("--enable-audio=" + builtins.concatStringsSep "," finalAttrs.enabledOutputModes)
     "lib_cv_va_copy=yes"
     "lib_cv___va_copy=yes"
   ]
@@ -108,9 +111,14 @@ stdenv.mkDerivation rec {
     cp ${./timidity.cfg} $out/share/timidity/timidity.cfg
     substituteAllInPlace $out/share/timidity/timidity.cfg
     tar --strip-components=1 -xf $instruments -C $out/share/timidity/
-    # All but one of the symlinks in the instruments tarball have their permissions set to 0000.
-    # This causes problems on systems like Darwin that actually use symlink permissions.
-    chmod -Rh u+rwX $out/share/timidity/
+  ''
+  # All but one of the symlinks in the instruments tarball have their permissions set to 0000.
+  # This causes problems on systems like Darwin that actually use symlink permissions.
+  # Nix chowns the output to root but never canonicalises symlink modes, so this has to grant
+  # read to everyone: with u+rwX only root could readlink(), which breaks NAR serialisation
+  # (`nix copy`, `nix-copy-closure`) for unprivileged users.
+  + ''
+    chmod -Rh a+rX $out/share/timidity/
   '';
 
   passthru.tests = nixosTests.timidity;
@@ -123,4 +131,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = "timidity";
   };
-}
+})
