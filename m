From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tirith: add updateScript
Date: Wed, 02 Sep 2026 19:02:25 +0000
Message-ID: <559243.patch.871734e8b686@nixpkgs.nixlore.dev>
In-Reply-To: <559243@nixpkgs.nixlore.dev>
References: <559243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559243/commits/871734e8b6860f3763887c460c7558e5e8cb79c1
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use nix-update so src and cargoHash stay in sync.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 pkgs/by-name/ti/tirith/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
index 7969d296cfb3..b9e416805689 100644
--- a/pkgs/by-name/ti/tirith/package.nix
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   installShellFiles,
   versionCheckHook,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (final: {
   pname = "tirith";
@@ -79,6 +80,8 @@ rustPlatform.buildRustPackage (final: {
       --fish <("$out/bin/tirith" completions fish)
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Shell security tool that guards against homograph URL attacks, pipe-to-shell exploits, and other command-line threats before they execute";
     homepage = "https://github.com/sheeki03/tirith";
