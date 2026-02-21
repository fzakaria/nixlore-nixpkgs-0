From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] popt: hardcode sysconfdir to /etc
Date: Sat, 21 Feb 2026 12:33:01 +0000
Message-ID: <492753.patch.6c168ae5b5fb@nixpkgs.nixlore.dev>
In-Reply-To: <492753@nixpkgs.nixlore.dev>
References: <492753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492753/commits/6c168ae5b5fbe319d189656681a65d0535208307
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While stracing a program that uses popt for parsing command line
options, we can observe that it tries to look for the configuration file
in /nix/store/../etc instead of /etc:

openat(AT_FDCWD, "/nix/store/yywbzjm7yy89y5z23jazngbv4585rqbr-popt-1.19/etc/popt", O_RDONLY) = -1 ENOENT (No such file or directory)

This is obviously wrong, as it would hinder a user from modifying the
system-wide popt configuration (e.g. using environment.etc on a NixOS
system). Let's fix this issue by explicitly setting --sysconfdir to
/etc.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/po/popt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
index 4e795937e102..8647f1e2d94d 100644
--- a/pkgs/by-name/po/popt/package.nix
+++ b/pkgs/by-name/po/popt/package.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ];
 
+  configureFlags = [
+    # Otherwise, it configures sysconfdir as $out/etc.
+    "--sysconfdir=/etc"
+  ];
+
   doCheck = false; # fails
 
   meta = {
