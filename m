From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rayburst: give aria2-next a CA bundle
Date: Sat, 28 Nov 2026 01:37:15 +0000
Message-ID: <594419.patch.3f71da066bdf@nixpkgs.nixlore.dev>
In-Reply-To: <594419@nixpkgs.nixlore.dev>
References: <594419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594419/commits/3f71da066bdfbd2ccb6774818173ff34a7986f16
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayburst/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 671bd25f1bda..18f9ae3d4844 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -21,6 +21,7 @@
   wrapGAppsHook4,
   desktop-file-utils,
   xdg-utils,
+  cacert,
   nix-update-script,
 }:
 let
@@ -119,6 +120,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set APPIMAGE "$out/bin/rayburst"
     )
     wrapGApp $out/bin/rayburst
+
+    wrapProgram $out/bin/aria2-next \
+      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
