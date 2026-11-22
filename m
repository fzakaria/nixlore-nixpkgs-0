From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] mozillavpn: use --subpackage in updateScript
Date: Sun, 22 Nov 2026 23:05:42 +0000
Message-ID: <591897.patch.00d8e7f1bba2@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/00d8e7f1bba2adae2555256163a13483fa41e274
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/mozillavpn/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
index 4c7f82cd29c0..05ead50b4b06 100644
--- a/pkgs/by-name/mo/mozillavpn/package.nix
+++ b/pkgs/by-name/mo/mozillavpn/package.nix
@@ -1,5 +1,4 @@
 {
-  _experimental-update-script-combinators,
   buildGoModule,
   cargo,
   cmake,
@@ -117,13 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
     cp ../linux/org.mozilla.vpn.rules-others "$out/share/polkit-1/rules.d/org.mozilla.vpn.rules"
   '';
 
-  passthru.updateScript = _experimental-update-script-combinators.sequence [
-    (nix-update-script { })
-    (nix-update-script {
-      attrPath = "mozillavpn.netfilter";
-      extraArgs = [ "--version=skip" ];
-    })
-  ];
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "netfilter"
+    ];
+  };
 
   meta = {
     description = "Client for the Mozilla VPN service";
