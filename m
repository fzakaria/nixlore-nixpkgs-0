From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] okolors: modernize a bit
Date: Thu, 04 Jun 2026 19:04:21 +0000
Message-ID: <528075.patch.2a61b37f41b6@nixpkgs.nixlore.dev>
In-Reply-To: <528075@nixpkgs.nixlore.dev>
References: <528075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528075/commits/2a61b37f41b6020bc00f8ff4c83e55446dbedd46
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okolors/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/okolors/package.nix b/pkgs/by-name/ok/okolors/package.nix
index 3851acd94b1f..a7021e50cea0 100644
--- a/pkgs/by-name/ok/okolors/package.nix
+++ b/pkgs/by-name/ok/okolors/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -9,21 +10,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.9.0";
 
   src = fetchFromGitHub {
-    owner = "Ivordir";
+    owner = "IanManske";
     repo = "Okolors";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RSkZUkwCn9uvvT2dIqM2Q4+mRqjUegVuXCms5DBugbk=";
   };
 
   cargoHash = "sha256-ceFyFbNmC7PoleTejymQw9Ii9rxx2qJmFifNAQjLVUM=";
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Generate a color palette from an image using k-means clustering in the Oklab color space";
-    homepage = "https://github.com/Ivordir/Okolors";
+    homepage = "https://github.com/IanManske/Okolors";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sandarukasa
     ];
+    changelog = "https://github.com/IanManske/Okolors/releases/tag/v${finalAttrs.version}";
     mainProgram = "okolors";
   };
 })
