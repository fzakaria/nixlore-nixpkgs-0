From: "Benjamin Ruhlig" <benjamin.ruhlig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: 0.27.0 -> 0.31.1
Date: Sun, 28 Jun 2026 14:08:49 +0000
Message-ID: <536315.patch.cae14f35714e@nixpkgs.nixlore.dev>
In-Reply-To: <536315@nixpkgs.nixlore.dev>
References: <536315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536315/commits/cae14f35714e3fcb2330b3b511d3ad85a997141c
X-GitHub-Login: ben-ruhlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update agent-browser to v0.31.1.

The v0.31.1 source declares packageManager = pnpm@11.1.3 and
engines.pnpm >=11.0.0, so switch the package from pnpm_10 to pnpm_11.

Release notes:
https://github.com/vercel-labs/agent-browser/releases/tag/v0.31.1
---
 pkgs/by-name/ag/agent-browser/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 443788e686b5..26cbf26bb18a 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   rustPlatform,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   pnpmConfigHook,
   geist-font,
   nix-update-script,
@@ -14,15 +14,15 @@
 }:
 
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
 
-  version = "0.27.0";
+  version = "0.31.1";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${version}";
-    hash = "sha256-c+AJAXMX88t+zzFsEAtFJDjDY5EbhmEyMRGFL4t63nE=";
+    hash = "sha256-uCLzNQ0NAeg1TtA6tcBhTu5VTyjkumsyiEpAhYLPQD0=";
   };
 
   # The Rust CLI embeds the dashboard UI via RustEmbed at compile time.
@@ -44,7 +44,7 @@ let
       inherit version src pnpm;
       pnpmWorkspaces = [ "dashboard" ];
       fetcherVersion = 3;
-      hash = "sha256-ldxmXpejqVN/xuWcdLYMwNPc1VZ1rdNwRrumy8Is3N4=";
+      hash = "sha256-+e7GKjgSn2nlXNGQVSZdsmfJ7FboCgkkW2t5g4TghaM=";
     };
 
     pnpmWorkspaces = [ "dashboard" ];
@@ -83,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-2u7yokHCxIVq16370Mg+n5kf03yUDYJmctFxN1fnaAA=";
+  cargoHash = "sha256-2td6rEG2uX8qDhcoZbvMZOjzOXTtnlxGvu4AzIALdtA=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
