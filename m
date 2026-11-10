From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] das_watchdog: add updateScript
Date: Tue, 10 Nov 2026 22:56:07 +0000
Message-ID: <586446.patch.c66fd6ac6b72@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/c66fd6ac6b7205f10d5d3bc9e07a266fb39169e3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is 0-unstable-<date> and src is pinned by rev, so the generic rewriter only changes the version and the source hash stays equal (bot reason hashes-equal). nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/da/das_watchdog/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/da/das_watchdog/package.nix b/pkgs/by-name/da/das_watchdog/package.nix
index 14d2545a5adf..4b92b9281304 100644
--- a/pkgs/by-name/da/das_watchdog/package.nix
+++ b/pkgs/by-name/da/das_watchdog/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   libgtop,
   xmessage,
   which,
@@ -32,6 +33,10 @@ stdenv.mkDerivation {
     cp test_rt $out/bin/
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://github.com/kmatheussen/das_watchdog";
     description = "General watchdog for the linux operating system";
