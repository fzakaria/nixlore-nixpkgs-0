From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: fix missing gnused in vpnc-script wrapper
Date: Sat, 26 Sep 2026 00:53:12 +0000
Message-ID: <567017.patch.2cf492b54118@nixpkgs.nixlore.dev>
In-Reply-To: <567017@nixpkgs.nixlore.dev>
References: <567017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567017/commits/2cf492b541181aafe44ee38d1fc392a6c41db80e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d926e5429cf5190c8053b299df613cf7eed5d183)
---
 pkgs/by-name/gp/gpclient/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 9d39e189cb9b..4320bf280126 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -13,6 +13,7 @@
   gmp,
   gnutls,
   gnugrep,
+  gnused,
   gpauth,
   gtk3,
   iproute2,
@@ -29,6 +30,7 @@
   perl,
   pkg-config,
   systemd,
+  unixtools,
   zlib,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
@@ -130,7 +132,9 @@ rustPlatform.buildRustPackage {
             coreutils
             gawk
             gnugrep
+            gnused
             net-tools
+            unixtools.ps
           ]
           ++ lib.optionals stdenv.hostPlatform.isLinux [
             iproute2
@@ -144,6 +148,17 @@ rustPlatform.buildRustPackage {
     substituteInPlace $out/lib/NetworkManager/dispatcher.d/pre-down.d/gpclient.down \
       --replace-fail /usr/bin/gpclient $out/bin/gpclient
 
+    # The dispatcher skips dotfiles, so the .gpclient-nm-hook-wrapped
+    # payload next to the wrapper is not run as a second script.
+    wrapProgram "$out/lib/NetworkManager/dispatcher.d/gpclient-nm-hook" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          unixtools.ps
+        ]
+      }"
+
     install -Dm644 packaging/files/usr/share/applications/gpgui.desktop \
       $out/share/applications/gpgui.desktop
     substituteInPlace $out/share/applications/gpgui.desktop \
