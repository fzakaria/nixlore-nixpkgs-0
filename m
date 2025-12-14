From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gpclient: use postPatch to patch files
Date: Sun, 14 Dec 2025 18:45:10 +0000
Message-ID: <470816.patch.3b0ee6d7cea6@nixpkgs.nixlore.dev>
In-Reply-To: <470816@nixpkgs.nixlore.dev>
References: <470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470816/commits/3b0ee6d7cea6a4d8494cfd8c749c8549021db2be
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index c65830a3af13..2375fdaadf98 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -60,11 +60,13 @@ rustPlatform.buildRustPackage {
     gnutls
   ];
 
-  preConfigure = ''
+  postPatch = ''
     substituteInPlace crates/common/src/constants.rs \
       --replace-fail /usr/bin/gpauth ${gpauth}/bin/gpauth
     substituteInPlace crates/openconnect/src/vpn_utils.rs \
       --replace-fail /usr/sbin/vpnc-script ${vpnc-scripts}/bin/vpnc-script
+    substituteInPlace packaging/files/usr/share/applications/gpgui.desktop \
+      --replace-fail /usr/bin/gpclient gpclient
   '';
 
   postInstall = ''
@@ -76,9 +78,4 @@ rustPlatform.buildRustPackage {
     wrapProgram "$out/bin/gpclient" \
       --prefix GIO_EXTRA_MODULES : ${glib-networking}/lib/gio/modules
   '';
-
-  postFixup = ''
-    substituteInPlace $out/share/applications/gpgui.desktop \
-      --replace-fail /usr/bin/gpclient gpclient
-  '';
 }
