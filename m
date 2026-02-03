From: "Xyven" <git@xyven.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipr: fix gcc15 build
Date: Tue, 03 Feb 2026 23:32:59 +0000
Message-ID: <486755.patch.f438857c8e6a@nixpkgs.nixlore.dev>
In-Reply-To: <486755@nixpkgs.nixlore.dev>
References: <486755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486755/commits/f438857c8e6af938651ba9bf115f13413cae80b9
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add oniguruma as a build input for the Rust package as vendored version fails to compile.
---
 pkgs/by-name/pi/pipr/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pipr/package.nix b/pkgs/by-name/pi/pipr/package.nix
index 20b38d4ea515..02c3b9892e3a 100644
--- a/pkgs/by-name/pi/pipr/package.nix
+++ b/pkgs/by-name/pi/pipr/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   rustPlatform,
   bubblewrap,
+  oniguruma,
+  pkg-config,
   makeWrapper,
 }:
 
@@ -19,7 +21,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-SRIv/dZcyKm2E7c5/LtMCDnh+SDqPhJ01GZtkj0RgA0=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [ oniguruma ];
+
+  # use system oniguruma since the bundled one fails to build with gcc15
+  env.RUSTONIG_SYSTEM_LIBONIG = 1;
+
   postFixup = ''
     wrapProgram "$out/bin/pipr" --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
   '';
