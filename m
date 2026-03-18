From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] dovecot-fts-flatcurve: only build for dovecot 2.3
Date: Wed, 18 Mar 2026 01:39:27 +0000
Message-ID: <500892.patch.5cf87fa23676@nixpkgs.nixlore.dev>
In-Reply-To: <500892@nixpkgs.nixlore.dev>
References: <500892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500892/commits/5cf87fa23676462d01a07ec88fe285a78c08817c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jappie3 <jappie3+git@jappie.dev>
---
 pkgs/by-name/do/dovecot-fts-flatcurve/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
index 7cceb60a6fc5..857bdea41bae 100644
--- a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
+++ b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  dovecot,
+  # only build for dovecot 2.3 as the package is part of dovecot since 2.4
+  dovecot_2_3,
   xapian,
 }:
 
@@ -29,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-dovecot=${dovecot}/lib/dovecot"
+    "--with-dovecot=${lib.getLib dovecot_2_3}/lib/dovecot"
     "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
   ];
 
