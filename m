From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] songrec: 0.6.7 -> 0.7.3
Date: Fri, 05 Jun 2026 10:58:55 +0000
Message-ID: <528351.patch.48675b5df37f@nixpkgs.nixlore.dev>
In-Reply-To: <528351@nixpkgs.nixlore.dev>
References: <528351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528351/commits/48675b5df37ff6ae53dd5ce6b7ad6e3bfe576223
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/songrec/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/songrec/package.nix b/pkgs/by-name/so/songrec/package.nix
index c53227fb1077..a61ef8400419 100644
--- a/pkgs/by-name/so/songrec/package.nix
+++ b/pkgs/by-name/so/songrec/package.nix
@@ -14,24 +14,26 @@
   libpulseaudio,
   versionCheckHook,
   nix-update-script,
+  pipewire,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "songrec";
-  version = "0.6.7";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "marin-m";
     repo = "songrec";
     tag = finalAttrs.version;
-    hash = "sha256-lCwFMBQ6IimNtXYMfTnFOpwOO2qbwijOEZ+oMsQKAP0=";
+    hash = "sha256-6DT5KY6Y3CPTFLNG+EostAlMgZ35SLv8r9EXtRadC2U=";
   };
 
-  cargoHash = "sha256-BhDFGkvY6c8XbhJpFX1w8CSXK9IY/HiysNoooytFT9I=";
+  cargoHash = "sha256-9R7HwTwjeCBIxX2xHs++9Zl0SMRmHPHDD1OHNa4q+jI=";
 
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook4
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
@@ -42,6 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libadwaita
     libpulseaudio
     libsoup_3
+    pipewire
   ];
 
   preFixup = ''
