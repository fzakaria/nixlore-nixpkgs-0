From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-spellcheck: use oniguruma over vendored version and use __structuredAttrs
Date: Fri, 13 Nov 2026 09:20:27 +0000
Message-ID: <587572.patch.535b0b9b0f47@nixpkgs.nixlore.dev>
In-Reply-To: <587572@nixpkgs.nixlore.dev>
References: <587572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587572/commits/535b0b9b0f47b120111a73fe1bde41be364ff136
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-spellcheck/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
index 751182a5553e..d69ef214ce24 100644
--- a/pkgs/by-name/ca/cargo-spellcheck/package.nix
+++ b/pkgs/by-name/ca/cargo-spellcheck/package.nix
@@ -3,12 +3,16 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
+  oniguruma,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-spellcheck";
   version = "0.15.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "drahnr";
     repo = "cargo-spellcheck";
@@ -18,9 +22,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0TsDcdO7qCVcj6eNVu/lcehwsO2IhpNzW1C9zLbXXJs=";
 
-  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+
+  buildInputs = [ oniguruma ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+  env = {
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  };
 
   preCheck = "HOME=$(mktemp -d)";
 
