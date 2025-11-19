From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: Add `passthru.updateScript` to package
Date: Wed, 19 Nov 2025 12:55:30 +0000
Message-ID: <463173.patch.6596a30b2e5e@nixpkgs.nixlore.dev>
In-Reply-To: <463173@nixpkgs.nixlore.dev>
References: <463173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463173/commits/6596a30b2e5e3d5dbe587e452da27f69c3eaa3e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97943bc8c1d9a4c2f0969a2ef3c697e688b19df9)
---
 pkgs/by-name/bu/buildbox/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index e848f28b9170..ceb8090edc37 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -18,6 +18,7 @@
   libuuid,
   tomlplusplus,
   fuse3,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/buildbox-run --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Set of tools for remote worker build execution";
     homepage = "https://gitlab.com/BuildGrid/buildbox/";
