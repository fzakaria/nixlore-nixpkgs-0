From: "goiabae" <gm4ch4d0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add enclosing @end verbatim to gnucobol texi docs
Date: Fri, 25 Jul 2025 18:00:33 +0000
Message-ID: <428408.patch.689fddd8abde@nixpkgs.nixlore.dev>
In-Reply-To: <428408@nixpkgs.nixlore.dev>
References: <428408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428408/commits/689fddd8abde98866b564425c9d1b942b845925b
X-GitHub-Login: goiabae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes installation/building-docs error. Related makefile output:

gnucobol.texi:2765: no matching `@end verbatim'
gnucobol.texi:2736: Next reference to nonexistent `Appendix J'
---
 pkgs/by-name/gn/gnucobol/fix-verbatim.patch | 11 +++++++++++
 pkgs/by-name/gn/gnucobol/package.nix        |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnucobol/fix-verbatim.patch

diff --git a/pkgs/by-name/gn/gnucobol/fix-verbatim.patch b/pkgs/by-name/gn/gnucobol/fix-verbatim.patch
new file mode 100644
index 000000000000..967723e399c0
--- /dev/null
+++ b/pkgs/by-name/gn/gnucobol/fix-verbatim.patch
@@ -0,0 +1,11 @@
+--- a/doc/cbrunt.tex	2023-07-28 14:20:48.000000000 -0300
++++ b/doc/cbrunt.tex	2025-07-25 13:18:43.553275270 -0300
+@@ -212,5 +212,7 @@
+                    current_date YYYYMMDDHHMMSS+01:00
+
+
++@end verbatim
++
+ @section Call environment
+ @verbatim
+
diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index fb420d14264f..2f6f0bf283e0 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-libxml2-include.patch
+    ./fix-verbatim.patch
   ];
 
   # Skips a broken test
