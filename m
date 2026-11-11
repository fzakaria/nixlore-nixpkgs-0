From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rsync: restore t_acl snprintf workaround
Date: Wed, 11 Nov 2026 07:37:01 +0000
Message-ID: <586590.patch.622792c9ea49@nixpkgs.nixlore.dev>
In-Reply-To: <586590@nixpkgs.nixlore.dev>
References: <586590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586590/commits/622792c9ea4909f24c29052fe36f3eb046d65f63
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsync/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 6cadb8c94412..6d0f6542ab76 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -40,6 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ];
 
+  # Remove with the first upstream release that links t_acl against the snprintf fallback.
+  postPatch = ''
+    substituteInPlace Makefile.in \
+      --replace-fail 'T_ACL_OBJ = t_acl.o lib/acl.o' 'T_ACL_OBJ = t_acl.o lib/acl.o lib/snprintf.o'
+  '';
+
   preBuild = ''
     patchShebangs ./runtests.py ./support/rrsync
 
