From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tau-tower: unvendor openssl
Date: Sun, 04 Oct 2026 20:50:00 +0000
Message-ID: <570283.patch.255a4d670445@nixpkgs.nixlore.dev>
In-Reply-To: <570283@nixpkgs.nixlore.dev>
References: <570283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570283/commits/255a4d6704451a339193aadb44c57070c8d693c9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tau-tower/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tau-tower/package.nix b/pkgs/by-name/ta/tau-tower/package.nix
index 8aae671f4cec..97d649c8f395 100644
--- a/pkgs/by-name/ta/tau-tower/package.nix
+++ b/pkgs/by-name/ta/tau-tower/package.nix
@@ -3,8 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
 
-  perl,
   pkg-config,
+  openssl,
 
   nix-update-script,
 }:
@@ -23,10 +23,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Qv97FTiccfQSBI2OBfl31p3oF/JCL/+UXkK+owuByDY=";
 
-  nativeBuildInputs = [
-    perl
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
 
   passthru.updateScript = nix-update-script { };
 
