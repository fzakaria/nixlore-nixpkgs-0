From: "74k1" <git.t@betsumei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waytator: add wl-clipboard as runtime dependency
Date: Tue, 13 Oct 2026 11:04:19 +0000
Message-ID: <573560.patch.3c9a726eb832@nixpkgs.nixlore.dev>
In-Reply-To: <573560@nixpkgs.nixlore.dev>
References: <573560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573560/commits/3c9a726eb8324dc37bcfebb7fdae6c7efdb53d78
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index c5d0de462f26..c394d80da3e0 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   libadwaita,
   makeWrapper,
+  wl-clipboard,
   fetchFromGitHub,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/waytator \
-      --prefix PATH : ${lib.makeBinPath [ tesseract ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          tesseract
+          wl-clipboard
+        ]
+      }
   '';
 
   mesonBuildType = "release";
