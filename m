From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] subversion: enable strictDeps
Date: Mon, 13 Apr 2026 11:44:23 +0000
Message-ID: <509535.patch.0244c00c63bb@nixpkgs.nixlore.dev>
In-Reply-To: <509535@nixpkgs.nixlore.dev>
References: <509535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509535/commits/0244c00c63bb9f8c004adce3da1428d81de1af07
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index b47618c7e42c..da4e42a1b12f 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -63,7 +63,8 @@ let
         autoconf
         libtool
         python3
-      ];
+      ]
+      ++ lib.optional perlBindings perl; # Needed for swig / EXTERN.h
 
       buildInputs = [
         zlib
@@ -82,6 +83,8 @@ let
       ++ lib.optional perlBindings perl
       ++ lib.optional saslSupport sasl;
 
+      strictDeps = true;
+
       patches = [
         ./apr-1.patch
 
