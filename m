From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] ptouch-print: add updateScript
Date: Tue, 10 Nov 2026 22:56:10 +0000
Message-ID: <586446.patch.dfaf268f4d22@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/dfaf268f4d22b6845020d260790296d5a96af0e3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchgit of a self-hosted repository, so nix-update stops with "VersionError: Please specify the version". Add unstableGitUpdater with tagPrefix v (the tags are v1.9) and shallowClone = false, because the server uses the dumb HTTP transport. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/pt/ptouch-print/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index f5e0abfe70e7..9cb5bd420f63 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -11,6 +11,7 @@
   libusb1,
   pkg-config,
   stdenv,
+  unstableGitUpdater,
   zlib,
 }:
 
@@ -51,6 +52,11 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+    shallowClone = false;
+  };
+
   meta = {
     description = "Command line tool to print labels on Brother P-Touch printers on Linux";
     homepage = "https://dominic.familie-radermacher.ch/projekte/ptouch-print/";
