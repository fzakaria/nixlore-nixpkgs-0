From: "Prasurjya Pran Borah" <96339995+iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] herdr-desktop: 0.1.15 -> 0.1.16
Date: Mon, 23 Nov 2026 09:38:54 +0000
Message-ID: <592043.patch.0fb4b060c291@nixpkgs.nixlore.dev>
In-Reply-To: <592043@nixpkgs.nixlore.dev>
References: <592043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592043/commits/0fb4b060c291e200add6ed7d4f283d5faa89ab72
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdr-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
index 904d15f51225..631a18ceb92f 100644
--- a/pkgs/by-name/he/herdr-desktop/package.nix
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -40,7 +40,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr-desktop";
-  version = "0.1.15";
+  version = "0.1.16";
 
   __structuredAttrs = true;
 
@@ -49,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "herdr-app";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-CNktD+tQrMMN4vpzFPZkZWnwDalaTkUV0A2UiLVeO3E=";
+    hash = "sha256-yR8tu/a5TXJktYTdb9mkqXY4jKPGljfTQbYraP/S8Ss=";
   };
 
-  cargoHash = "sha256-usCdairGam65XVKtb1jJpRC0tNXnoafAnMFQjPgvgqQ=";
+  cargoHash = "sha256-mO00lakVFzV2pDsMVR9l1N8IBSkFiMCN3Agk66/ePoQ=";
 
   # zig.fetchDeps fails in the Darwin sandbox with CertificateBundleLoadFailure:
   # Zig reads its root certificates from the system keychains, which the
@@ -129,7 +129,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           '"Managed by nix: update it there."'
 
       # The tests use /var/tmp, which the sandbox lacks.
-      for f in src/{mod_files.rs,mods.rs,mods/lifecycle_tests.rs,mods/render_tests.rs,update_notes.rs,window.rs}; do
+      for f in src/{main.rs,mods/lifecycle_tests.rs,update_notes.rs,window.rs}; do
         substituteInPlace "$f" --replace-fail /var/tmp "$TMPDIR"
       done
 
