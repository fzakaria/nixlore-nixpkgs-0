From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: include wrapGAppsHook3
Date: Wed, 24 Dec 2025 07:06:06 +0000
Message-ID: <473788.patch.3e3e0101c01d@nixpkgs.nixlore.dev>
In-Reply-To: <473788@nixpkgs.nixlore.dev>
References: <473788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473788/commits/3e3e0101c01dbff7ed33942cc9854d8ab57c8b7f
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index fddb51d8133e..7ae09fd008df 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -12,6 +12,7 @@
   nix-update-script,
   enableWlrSupport ? !stdenv.hostPlatform.isDarwin,
   enableMonochromeIcon ? false,
+  wrapGAppsHook3,
 }:
 
 assert stdenv.hostPlatform.isDarwin -> (!enableWlrSupport);
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qttools
     kdePackages.wrapQtAppsHook
     makeBinaryWrapper
+    wrapGAppsHook3
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     imagemagick
@@ -94,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/share/metainfo
   '';
 
+  dontWrapGApps = true;
   dontWrapQtApps = true;
 
   postFixup =
@@ -107,7 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       wrapProgram $out/${binary} \
         ${lib.optionalString enableWlrSupport "--prefix PATH : ${lib.makeBinPath [ grim ]}"} \
-        ''${qtWrapperArgs[@]}
+        ''${qtWrapperArgs[@]} \
+        ''${gappsWrapperArgs[@]}
     '';
 
   passthru.updateScript = nix-update-script { };
