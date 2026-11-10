From: "Marien Zwart" <marien.zwart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wprs: add missing zstd dependency to fix build
Date: Tue, 10 Nov 2026 11:31:58 +0000
Message-ID: <586049.patch.965347bff0e1@nixpkgs.nixlore.dev>
In-Reply-To: <586049@nixpkgs.nixlore.dev>
References: <586049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586049/commits/965347bff0e179b5bfde6c157145f0e4cd1260c3
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #570944 (this package was flagged as containing a vendored copy of
zstd). With #537108 merged this now fails to build (see
https://hydra.nixos.org/build/352715977/step/1/log).

Add the dependency so it builds again.
---
 pkgs/by-name/wp/wprs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
index 858f902228bb..4cd9df965d4a 100644
--- a/pkgs/by-name/wp/wprs/package.nix
+++ b/pkgs/by-name/wp/wprs/package.nix
@@ -7,6 +7,7 @@
   python3,
   runCommand,
   wprs,
+  zstd,
 }:
 rustPlatform.buildRustPackage {
   pname = "wprs";
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     libxkbcommon
     (python3.withPackages (pp: with pp; [ psutil ]))
+    zstd
   ];
 
   cargoHash = "sha256-khU7SfEfEIlRqI0bFxP57cVUxoIBRso7o0Rw+i2MtSc=";
