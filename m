From: "User-Aditya-Dhyani" <218492597+User-Aditya-Dhyani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kronosnet: 1.33 -> 1.35
Date: Tue, 28 Jul 2026 15:09:11 +0000
Message-ID: <546721.patch.501e807cf017@nixpkgs.nixlore.dev>
In-Reply-To: <546721@nixpkgs.nixlore.dev>
References: <546721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546721/commits/501e807cf017b3fa2b674221d6cc2f1f1c70d7ec
X-GitHub-Login: User-Aditya-Dhyani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #544623 and fixes #544133
https://github.com/kronosnet/kronosnet/releases/tag/v1.35
Wireshark added as a dependency in upstream kronosnet repository in v1.34
https://github.com/kronosnet/kronosnet/releases/tag/v1.34
Owing to this, wireshark (and subsequently glib) added as optional dependencies using withWiresharkDissector (default: false) argument for kronosnet v1.35
---
 pkgs/by-name/kr/kronosnet/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/kronosnet/package.nix b/pkgs/by-name/kr/kronosnet/package.nix
index 894f45243e50..04010ad78507 100644
--- a/pkgs/by-name/kr/kronosnet/package.nix
+++ b/pkgs/by-name/kr/kronosnet/package.nix
@@ -17,17 +17,20 @@
   zlib,
   zstd,
   doxygen,
+  withWiresharkDissector ? false,
+  wireshark,
+  glib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kronosnet";
-  version = "1.33";
+  version = "1.35";
 
   src = fetchFromGitHub {
     owner = "kronosnet";
     repo = "kronosnet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mLpHV54BqYmWNjkoNt2v/lu/QfMwkHeMgMUCDEGeUPI=";
+    hash = "sha256-dlokVXqm1U9tt7/X07TQ7076yYXVjarHq01+R3sqCJM=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     zlib
     zstd
+  ]
+  ++ lib.optionals withWiresharkDissector [
+    wireshark
+    glib
+  ];
+
+  configureFlags = [
+    (lib.enableFeature withWiresharkDissector "wireshark-dissector")
   ];
 
   meta = {
