From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd: do not install workspace xtask helper
Date: Thu, 25 Jun 2026 19:19:04 +0000
Message-ID: <535366.patch.d8a592339a34@nixpkgs.nixlore.dev>
In-Reply-To: <535366@nixpkgs.nixlore.dev>
References: <535366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535366/commits/d8a592339a349e82234e16cc1662f77da942d076
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sd 1.1.0 Cargo workspace builds both the sd CLI and an internal
xtask build helper. Restrict cargo build/test to the sd-cli package so
only the intended binary is installed.

Resolves #512682

Assisted-by: Grok 4.3 (xAI)
---
 pkgs/by-name/sd/sd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
index 4fa27641f1f0..e81eb4a00c00 100644
--- a/pkgs/by-name/sd/sd/package.nix
+++ b/pkgs/by-name/sd/sd/package.nix
@@ -18,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-iOCIX7hq8RqRihVQrVoU2qCTSziuJePxsexkDSCZS9c=";
 
+  # Only build the CLI; the workspace also has a build-only `xtask` helper.
+  cargoBuildFlags = [ "--package=sd-cli" ];
+  cargoTestFlags = [ "--package=sd-cli" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
