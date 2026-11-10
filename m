From: "Jade Wilk" <j.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripunzip: add zstd to buildinputs
Date: Tue, 10 Nov 2026 11:43:31 +0000
Message-ID: <586052.patch.47c54e24801e@nixpkgs.nixlore.dev>
In-Reply-To: <586052@nixpkgs.nixlore.dev>
References: <586052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586052/commits/47c54e24801eed9f9930374a535c14d7bcaec70d
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripunzip/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/ripunzip/package.nix b/pkgs/by-name/ri/ripunzip/package.nix
index 4468c4a8253c..d8275097bbc4 100644
--- a/pkgs/by-name/ri/ripunzip/package.nix
+++ b/pkgs/by-name/ri/ripunzip/package.nix
@@ -7,6 +7,7 @@
   testers,
   fetchzip,
   ripunzip,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-J6FtaWjeJhbSB1WoAbh6c4DeShPmqGgmh2NTNRS6CUk=";
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
   nativeBuildInputs = [ pkg-config ];
 
   checkFlags = [
