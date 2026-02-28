From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] polymath: add xprop to PATH
Date: Sat, 28 Feb 2026 05:28:36 +0000
Message-ID: <495100.patch.61974a2ecaee@nixpkgs.nixlore.dev>
In-Reply-To: <495100@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100/commits/61974a2ecaee5ce1912a683236c1950a406334fc
X-GitHub-Login: DarkJaguar91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polymath/Flutter seems to depend on xprop in some way as it repeatedly
prints "flutter: Missing required executables. Exception: Couldn't find
the executable xprop in the path." to stdout.
---
 pkgs/by-name/po/polymath/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
index 31a42bebb4a6..0285a264e8e7 100644
--- a/pkgs/by-name/po/polymath/package.nix
+++ b/pkgs/by-name/po/polymath/package.nix
@@ -11,6 +11,7 @@
   coreutils,
   glib,
   gnugrep,
+  xprop,
   libayatana-appindicator,
   libusb1,
   mpv,
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
           lib.makeBinPath [
             coreutils
             gnugrep
+            xprop
           ]
         }
 
