From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: fix missing gnused in vpnc-script wrapper
Date: Fri, 25 Sep 2026 22:36:06 +0000
Message-ID: <566994.patch.d926e5429cf5@nixpkgs.nixlore.dev>
In-Reply-To: <566994@nixpkgs.nixlore.dev>
References: <566994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566994/commits/d926e5429cf5190c8053b299df613cf7eed5d183
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 298550f140d5..6c2ea4f66e6f 100644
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
@@ -141,7 +143,9 @@ rustPlatform.buildRustPackage {
             coreutils
             gawk
             gnugrep
+            gnused
             net-tools
+            unixtools.ps
           ]
           ++ lib.optionals stdenv.hostPlatform.isLinux [
             iproute2
@@ -155,6 +159,17 @@ rustPlatform.buildRustPackage {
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
