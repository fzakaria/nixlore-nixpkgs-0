From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtk: 1.2.1 -> 1.3.0
Date: Sat, 05 Dec 2026 15:13:37 +0000
Message-ID: <597967.patch.415c81b440b2@nixpkgs.nixlore.dev>
In-Reply-To: <597967@nixpkgs.nixlore.dev>
References: <597967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597967/commits/415c81b440b2061f01cba353bc219ac7112d25d5
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/rtk/2026-12-02.log

Changelog: https://github.com/rtk-ai/rtk/blob/v1.3.0/CHANGELOG.md
Diff: https://github.com/rtk-ai/rtk/compare/v1.2.1...v1.3.0

Assisted-by: Crush (copilot/gemini-4-neon)
---
 pkgs/by-name/rt/rtk/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
index 6e89b47264a4..fc3346e12527 100644
--- a/pkgs/by-name/rt/rtk/package.nix
+++ b/pkgs/by-name/rt/rtk/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   makeWrapper,
@@ -16,19 +17,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rtk";
-  version = "1.2.1";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rtk-ai";
     repo = "rtk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sfx7rfoiXgnaqW0Gq5fiQqKY2NsSO7rwmxWxqTgkzbQ=";
+    hash = "sha256-xLHs8+kw9hSGbenKBryCSpkLsYB5LseqBpLV/XCyAd0=";
   };
 
-  cargoHash = "sha256-X1TkZyG/aYEhUeQmpxEG/rXi1iUCFkxSNc7iD1ZGCy8=";
+  cargoHash = "sha256-rom7Axo1S0J8mqddO3K5qZdzlyBFKTVmkzXeZzLA1qU=";
 
   postPatch = ''
+    substituteInPlace tests/exec_equivalence_test.rs \
+      --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
     substituteInPlace tests/run_shell_test.rs \
       --replace-fail /usr/bin/printf ${lib.getExe' coreutils "printf"} \
       --replace-fail /bin/echo ${lib.getExe' coreutils "echo"} \
