From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] pim6sd: add updateScript
Date: Tue, 10 Nov 2026 22:56:02 +0000
Message-ID: <586446.patch.386333063f3b@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/386333063f3b9d48f1618e2c046cee844efdf341
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is 0-unstable-<date> and src is pinned by rev, so the generic rewriter only changes the version and the source hash stays equal (bot reason hashes-equal). nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/pi/pim6sd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pim6sd/package.nix b/pkgs/by-name/pi/pim6sd/package.nix
index 23a823c194ed..b3d2b1706734 100644
--- a/pkgs/by-name/pi/pim6sd/package.nix
+++ b/pkgs/by-name/pi/pim6sd/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   lib,
   autoreconfHook,
   bison,
@@ -24,6 +25,10 @@ stdenv.mkDerivation {
     flex
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "PIM for IPv6 sparse mode daemon";
     homepage = "https://github.com/troglobit/pim6sd";
