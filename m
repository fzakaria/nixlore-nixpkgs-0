From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpy: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 01:07:36 +0000
Message-ID: <578587.patch.779efc9eaad5@nixpkgs.nixlore.dev>
In-Reply-To: <578587@nixpkgs.nixlore.dev>
References: <578587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578587/commits/779efc9eaad549535294e1141d4fba99a4d3c604
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/re/renpy/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index 107e3a4274a6..742b4d7ae4a8 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   assimp,
+  cacert,
   copyDesktopItems,
   desktopToDarwinBundle,
   fetchFromGitHub,
@@ -228,6 +229,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # replaced vendored cacert (upstream: https://github.com/renpy/renpy/issues/7466)
+  # copy instead of symlink because this file is distributed with games to end users outside nix
+  preFixup = lib.optionalString (finalAttrs.passthru.distributedRenpy != null) ''
+    chmod u+w $out/share/renpy/lib/python3.12/certifi
+    rm $out/share/renpy/lib/python3.12/certifi/cacert.pem
+    cp ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/renpy/lib/python3.12/certifi/cacert.pem
+  '';
+
   desktopItems = lib.optional (!minimal) (makeDesktopItem {
     name = "renpy";
     desktopName = "Ren'Py";
