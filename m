From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: Move `updateScript` to `gitUpdater`
Date: Fri, 27 Feb 2026 17:29:03 +0000
Message-ID: <494880.patch.e1a61dd5cfe9@nixpkgs.nixlore.dev>
In-Reply-To: <494880@nixpkgs.nixlore.dev>
References: <494880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494880/commits/e1a61dd5cfe93a1c1a7aeef9e07e06477d24538f
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should hopefully be more effective for regular updates upon
Buildbox releases.
---
 pkgs/by-name/bu/buildbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index f4c9533a6bef..a07e37b72e5f 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -19,7 +19,7 @@
   tomlplusplus,
   fuse3,
   curl,
-  nix-update-script,
+  gitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/buildbox-run --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "Set of tools for remote worker build execution";
