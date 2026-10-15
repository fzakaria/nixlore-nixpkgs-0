From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: strip codex-voice-host
Date: Thu, 15 Oct 2026 16:49:05 +0000
Message-ID: <574525.patch.4e80bbca47f2@nixpkgs.nixlore.dev>
In-Reply-To: <574525@nixpkgs.nixlore.dev>
References: <574525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574525/commits/4e80bbca47f2fd4a3ed320f55b690fb32ebca634
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5.5
---
 pkgs/by-name/co/codex/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 93dbf78b925b..e43bb528d13f 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -218,6 +218,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # the future once this software stabilizes.
   doCheck = false;
 
+  # codex-voice-host is moved out of bin/ before fixup; strip it too, or its
+  # debug info keeps gcc and glibc.dev in the runtime closure.
+  stripDebugList = [
+    "bin"
+    "codex-resources"
+  ];
+
   # Metadata enables voice package discovery even without a daemon.
   # Patch ps and package rg/bwrap directly: a wrapper fails the daemon's
   # staged-vs-running executable content check.
