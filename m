From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: fix aarch64-linux build with Linux 7.3 headers
Date: Wed, 18 Nov 2026 19:35:12 +0000
Message-ID: <590038.patch.426b5f4e25d4@nixpkgs.nixlore.dev>
In-Reply-To: <590038@nixpkgs.nixlore.dev>
References: <590038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590038/commits/426b5f4e25d42d6161880b1089accc45a294ee45
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ed/eden/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 230ca49c8b83..12bb9e6f4a76 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -11,6 +11,7 @@
   enet,
   fetchFromGitea,
   fetchFromGitHub,
+  fetchpatch,
   fetchurl,
   ffmpeg-headless,
   # FIXME: unpin when upstream supports fmt 12
@@ -83,6 +84,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-79/JmIRWysoc3psJqMFyiNc2gjTY4VhJfdNaiTvisMk=";
   };
 
+  patches = [
+    # Fix aarch64-linux build with Linux 7.3 headers, remove with the next release
+    (fetchpatch {
+      url = "https://git.eden-emu.dev/eden-emu/eden/commit/305f40100d76ec57b13c2f03eafd490db83691cb.patch";
+      includes = [ "src/core/arm/nce/arm_nce_asm_definitions.h" ];
+      hash = "sha256-mF8p82VZa+aYnC5pDBfOnaLJn7hTT6gOWWdTLn8qT44=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
