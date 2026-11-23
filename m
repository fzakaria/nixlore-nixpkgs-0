From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rsync: restore t_acl snprintf workaround
Date: Mon, 23 Nov 2026 18:46:37 +0000
Message-ID: <592212.patch.a06b6c35f8b4@nixpkgs.nixlore.dev>
In-Reply-To: <592212@nixpkgs.nixlore.dev>
References: <592212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592212/commits/a06b6c35f8b473f97a6196fde390171b723979cc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 622792c9ea4909f24c29052fe36f3eb046d65f63)
---
 pkgs/by-name/rs/rsync/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 49b1f5153eb2..ad262489468f 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -43,6 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./output-control-chars-no-locale.patch
   ];
 
+  # Remove with the first upstream release that links t_acl against the snprintf fallback.
+  postPatch = ''
+    substituteInPlace Makefile.in \
+      --replace-fail 'T_ACL_OBJ = t_acl.o lib/acl.o' 'T_ACL_OBJ = t_acl.o lib/acl.o lib/snprintf.o'
+  '';
+
   preBuild = ''
     patchShebangs ./runtests.py ./support/rrsync
 
