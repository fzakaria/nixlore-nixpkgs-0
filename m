From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaynotificationcenter: enable strictDeps, fix cross compilation
Date: Wed, 07 Jan 2026 14:29:21 +0000
Message-ID: <477751.patch.1af5adf823e0@nixpkgs.nixlore.dev>
In-Reply-To: <477751@nixpkgs.nixlore.dev>
References: <477751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477751/commits/1af5adf823e05079ab8c0d7ee28bf1f694e770da
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaynotificationcenter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix
index 61e505607a8b..02fc19e7eee7 100644
--- a/pkgs/by-name/sw/swaynotificationcenter/package.nix
+++ b/pkgs/by-name/sw/swaynotificationcenter/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     sassc
     scdoc
     vala
+    wayland-scanner
     wrapGAppsHook3
   ];
 
@@ -81,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     pantheon.granite7
     # systemd # ends with broken permission
-    wayland-scanner
   ];
 
   postPatch = ''
@@ -90,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/functions.vala --replace "/usr/local/etc/xdg/swaync" "$out/etc/xdg/swaync"
   '';
 
+  strictDeps = true;
+
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = "${xvfb-run}/bin/xvfb-run swaync --version";
