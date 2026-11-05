From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandhole: use system aws-lc
Date: Thu, 05 Nov 2026 10:06:56 +0000
Message-ID: <583550.patch.cbf9169c3c37@nixpkgs.nixlore.dev>
In-Reply-To: <583550@nixpkgs.nixlore.dev>
References: <583550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583550/commits/cbf9169c3c374512a44c1f621aff38a5261ff1dc
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandhole/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
index e3aa5289c422..845d55e7f2f3 100644
--- a/pkgs/by-name/sa/sandhole/package.nix
+++ b/pkgs/by-name/sa/sandhole/package.nix
@@ -1,9 +1,11 @@
 {
+  aws-lc,
   cmake,
   fetchFromCodeberg,
   installShellFiles,
   lib,
   lld,
+  pkg-config,
   rustPlatform,
   stdenv,
   versionCheckHook,
@@ -24,9 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     installShellFiles
+    pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ lld ];
 
+  buildInputs = [ aws-lc ];
+
   useNextest = true;
   # Skip tests that require networking.
   cargoTestFlags = [ "--profile=no-network" ];
