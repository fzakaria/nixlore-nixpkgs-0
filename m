From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-if-email-exists: 0.11.7 -> 0.11.9
Date: Mon, 12 Oct 2026 11:10:50 +0000
Message-ID: <573157.patch.7dbdc343d61b@nixpkgs.nixlore.dev>
In-Reply-To: <573157@nixpkgs.nixlore.dev>
References: <573157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573157/commits/7dbdc343d61b513996b328c7b35d89f4e594fbc0
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/check-if-email-exists/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/check-if-email-exists/package.nix b/pkgs/by-name/ch/check-if-email-exists/package.nix
index f78daac02127..a3b2800d9605 100644
--- a/pkgs/by-name/ch/check-if-email-exists/package.nix
+++ b/pkgs/by-name/ch/check-if-email-exists/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "check-if-email-exists";
-  version = "0.11.7";
+  version = "0.11.9";
 
   __structuredAttrs = true;
 
@@ -18,15 +18,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "reacherhq";
     repo = "check-if-email-exists";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KRnSTufgpmT6Yo+7NcaRARjtXOCwvbcXXX4or8YTmjo=";
+    hash = "sha256-x82NioTCi+NwPFHPV511sYrKSAXUkFAuTMS+X9l5cuA=";
   };
 
-  cargoHash = "sha256-syuwY4qpnvWTXDZ6onnpFSmiEs1GCttSDtR5+vzuUDY=";
+  cargoHash = "sha256-IWg6dlS8ohnuB5XkSMi4cfMiqbCy93kTMMHgCkyRNho=";
 
   # upstream forgot to bump crate version
   postPatch = ''
     substituteInPlace cli/Cargo.toml \
-      --replace-fail 'version = "0.11.6"' 'version = "${finalAttrs.version}"'
+      --replace-fail 'version = "0.11.8"' 'version = "${finalAttrs.version}"'
   '';
 
   nativeBuildInputs = [ pkg-config ];
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Check if an email address exists without sending any email";
     homepage = "https://github.com/reacherhq/check-if-email-exists";
     changelog = "https://github.com/reacherhq/check-if-email-exists/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ stepbrobd ];
     mainProgram = "check_if_email_exists";
   };
