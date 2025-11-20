From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] sentry-cli: apply fix-swift-lib-path patch only on darwin
Date: Thu, 20 Nov 2025 17:06:04 +0000
Message-ID: <463522.patch.00c59b747738@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522/commits/00c59b747738e51c822c61807ded0da17d4db62c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index ac1c66aca115..a0cb8d43f787 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -25,10 +25,8 @@ rustPlatform.buildRustPackage rec {
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
 
-  patches = [
-    (replaceVars ./fix-swift-lib-path.patch {
-      swiftLib = lib.getLib swift;
-    })
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    (replaceVars ./fix-swift-lib-path.patch { swiftLib = lib.getLib swift; })
   ];
 
   buildInputs = [ openssl ];
