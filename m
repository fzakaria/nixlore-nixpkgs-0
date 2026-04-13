From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imapsync: enable strictDeps
Date: Mon, 13 Apr 2026 11:46:53 +0000
Message-ID: <509537.patch.65881ce87e53@nixpkgs.nixlore.dev>
In-Reply-To: <509537@nixpkgs.nixlore.dev>
References: <509537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509537/commits/65881ce87e533762c950daa1aa918af9b4ae114a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapsync/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
index fb90b09245f1..6dc57db99845 100644
--- a/pkgs/by-name/im/imapsync/package.nix
+++ b/pkgs/by-name/im/imapsync/package.nix
@@ -28,7 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ procps ]}
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    perl
+  ];
 
   buildInputs = with perlPackages; [
     Appcpanminus
@@ -69,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
+  strictDeps = true;
+
   meta = {
     description = "Mail folder synchronizer between IMAP servers";
     homepage = "https://imapsync.lamiral.info";
