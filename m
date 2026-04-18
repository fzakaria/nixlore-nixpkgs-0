From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agent-browser: 0.26.0 -> 0.27.0
Date: Sat, 18 Apr 2026 00:27:33 +0000
Message-ID: <511044.patch.a188eba4c634@nixpkgs.nixlore.dev>
In-Reply-To: <511044@nixpkgs.nixlore.dev>
References: <511044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511044/commits/a188eba4c634d7131839c57431287da469fabdf5
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 2be3482f41c8..327271bcb537 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -14,13 +14,13 @@
 }:
 
 let
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${version}";
-    hash = "sha256-q3UcFTB8OMOrfx5xcNPtBBAwOxoscwrjGg+y8tdETm0=";
+    hash = "sha256-c+AJAXMX88t+zzFsEAtFJDjDY5EbhmEyMRGFL4t63nE=";
   };
 
   # The Rust CLI embeds the dashboard UI via RustEmbed at compile time.
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-ENIGFhZ+pXIZvEFUA0No3HpeHtxgJohMgx6F0wNpmO0=";
+  cargoHash = "sha256-2u7yokHCxIVq16370Mg+n5kf03yUDYJmctFxN1fnaAA=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
@@ -102,10 +102,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  # skills/ contains SKILL.md for tools like Claude Code
+  # The `skills` subcommand looks for `skills/` and `skill-data/` next to
+  # `bin/`, relative to the canonical exe path. See cli/src/skills.rs.
   postInstall = ''
-    mkdir -p $out/share/agent-browser
-    cp -r ../skills $out/share/agent-browser/
+    cp -r ../skills $out/skills
+    cp -r ../skill-data $out/skill-data
   '';
 
   passthru = {
