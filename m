From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doomrunner: add nix-update-script
Date: Tue, 24 Mar 2026 11:28:36 +0000
Message-ID: <503009.patch.a8166cd197d4@nixpkgs.nixlore.dev>
In-Reply-To: <503009@nixpkgs.nixlore.dev>
References: <503009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503009/commits/a8166cd197d440cdd7c0d3e702f21e99ca2c6eb6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doomrunner/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/doomrunner/package.nix b/pkgs/by-name/do/doomrunner/package.nix
index dc8594514f9a..a7609c649116 100644
--- a/pkgs/by-name/do/doomrunner/package.nix
+++ b/pkgs/by-name/do/doomrunner/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   kdePackages,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
       rm -rf $out/usr
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Preset-oriented graphical launcher of various ported Doom engines";
     mainProgram = "DoomRunner";
