From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dnsglobe: apply suggested changes
Date: Fri, 04 Sep 2026 15:32:30 +0000
Message-ID: <559938.patch.8de5b090590d@nixpkgs.nixlore.dev>
In-Reply-To: <559938@nixpkgs.nixlore.dev>
References: <559938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559938/commits/8de5b090590d5169d938683ca5d4cefa3af65f1c
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsglobe/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsglobe/package.nix b/pkgs/by-name/dn/dnsglobe/package.nix
index f0c8cd739cfc..7ce49a8fd04e 100644
--- a/pkgs/by-name/dn/dnsglobe/package.nix
+++ b/pkgs/by-name/dn/dnsglobe/package.nix
@@ -11,6 +11,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnsglobe";
   version = "0.5.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "514-labs";
@@ -25,8 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  versionCheckProgram = [ "${placeholder "out"}/bin/dnsglobe" ];
-
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
@@ -37,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/514-labs/dnsglobe";
     changelog = "https://github.com/514-labs/dnsglobe/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [];
+    maintainers = with lib.maintainers; [ cktiel ];
     mainProgram = "dnsglobe";
   };
 })
