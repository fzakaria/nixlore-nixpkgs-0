From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iina: 1.4.4 -> 1.5.0
Date: Thu, 08 Oct 2026 03:17:26 +0000
Message-ID: <571597.patch.da747d699931@nixpkgs.nixlore.dev>
In-Reply-To: <571597@nixpkgs.nixlore.dev>
References: <571597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571597/commits/da747d699931bc1da3c268b76e2184966889266f
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iina/iina/releases/tag/v1.5.0
Diff: https://github.com/iina/iina/compare/v1.4.4...v1.5.0
---
 pkgs/by-name/ii/iina/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index b7a6ff958d1e..127d0bf3de54 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -8,17 +8,20 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iina";
-  version = "1.4.4";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "https://github.com/iina/iina/releases/download/v${finalAttrs.version}/IINA.v${finalAttrs.version}.dmg";
-    hash = "sha256-3Q/AvUs3+1ehyNMNbjIBs6ZLr9KZWf5WlTlkYTI3vrE=";
+    hash = "sha256-j61QR5sQ4JZFBTRXzsRr1T0FTO0iQs/mj3RYZzWiDcc=";
   };
 
   nativeBuildInputs = [ undmg ];
 
   sourceRoot = "IINA.app";
 
+  # Patching shebangs in the app bundle invalidates its code signature.
+  dontPatchShebangs = true;
+
   installPhase = ''
     mkdir -p $out/{bin,Applications/IINA.app}
     cp -R . "$out/Applications/IINA.app"
