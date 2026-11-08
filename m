From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hgrep: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 07:34:31 +0000
Message-ID: <584850.patch.b1c6e893a819@nixpkgs.nixlore.dev>
In-Reply-To: <584850@nixpkgs.nixlore.dev>
References: <584850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584850/commits/b1c6e893a819bd78b108c066ec63b59b9a50231d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hg/hgrep/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hg/hgrep/package.nix b/pkgs/by-name/hg/hgrep/package.nix
index 35cac23994ba..83aaeba19b7f 100644
--- a/pkgs/by-name/hg/hgrep/package.nix
+++ b/pkgs/by-name/hg/hgrep/package.nix
@@ -2,26 +2,36 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  oniguruma,
   versionCheckHook,
   nix-update-script,
 }:
 
-let
-  version = "0.3.9";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hgrep";
-  inherit version;
+  version = "0.3.9";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rhysd";
     repo = "hgrep";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-xBLpEs0PvYb7sIca9yb3vhi2Bsr1BFqB0jlD+bZT2EI=";
   };
 
   cargoHash = "sha256-TP+PClv7FX3kRBwJ0RAKbKoTKpi7hTZgw/Z/ktFKbwQ=";
 
+  # Upstream hardcodes `linker=aarch64-linux-gnu-gcc` for aarch64-linux, breaking native builds
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
@@ -32,8 +42,9 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Grep with human-friendly search results";
     homepage = "https://github.com/rhysd/hgrep";
+    changelog = "https://github.com/rhysd/hgrep/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ axka ];
     mainProgram = "hgrep";
   };
-}
+})
