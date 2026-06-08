From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stats: fix app bundle signing
Date: Mon, 08 Jun 2026 10:58:53 +0000
Message-ID: <529479.patch.8dd574b98ee3@nixpkgs.nixlore.dev>
In-Reply-To: <529479@nixpkgs.nixlore.dev>
References: <529479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529479/commits/8dd574b98ee3b15a80c9a22f84bfd31db93dc22f
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index ab288d597aed..0da129d80fcb 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -2,11 +2,11 @@
   lib,
   swiftPackages,
   fetchFromGitHub,
-  darwin,
   leveldb,
   perl,
   actool,
   makeWrapper,
+  rcodesign,
   nix-update-script,
 }:
 
@@ -80,8 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     swift
     perl
     actool
-    darwin.autoSignDarwinBinariesHook
     makeWrapper
+    rcodesign
   ];
 
   buildInputs = [ leveldb ];
@@ -333,6 +333,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    # Stats is an app bundle with nested frameworks, so sign the bundle to
+    # generate sealed resources instead of signing only the Mach-O files
+    ${lib.getExe rcodesign} sign "$out/Applications/Stats.app"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
