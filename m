From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshguard: 2.5.1 -> 2.6.0
Date: Tue, 24 Nov 2026 20:33:43 +0000
Message-ID: <592698.patch.38d3438f9a05@nixpkgs.nixlore.dev>
In-Reply-To: <592698@nixpkgs.nixlore.dev>
References: <592698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592698/commits/38d3438f9a0528aeb13e8cf55029bede6389ae85
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ss/sshguard/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshguard/package.nix b/pkgs/by-name/ss/sshguard/package.nix
index c01b41c51db0..c76670232999 100644
--- a/pkgs/by-name/ss/sshguard/package.nix
+++ b/pkgs/by-name/ss/sshguard/package.nix
@@ -5,19 +5,28 @@
   autoreconfHook,
   bison,
   flex,
+  expect,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.5.1";
+  version = "2.6.0";
   pname = "sshguard";
 
   src = fetchurl {
     url = "mirror://sourceforge/sshguard/sshguard-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-mXoeDsKyFltHV8QviUgWLrU0GDlGr1LvxAaIXZfLifw=";
+    hash = "sha256-F89E4pznhTvS3xQleFlHoJftodT4f/sDqS1MmLrkZU0=";
   };
 
   doCheck = true;
 
+  nativeCheckInputs = [ expect ];
+
+  # The tests are expect scripts with a /usr/bin/env shebang
+  preCheck = ''
+    patchShebangs src
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
     bison
@@ -26,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--sysconfdir=/etc" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Protects hosts from brute-force attacks";
     mainProgram = "sshguard";
@@ -34,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       If an attack, such as several login failures within a few seconds, is detected, the offending IP is blocked.
     '';
     homepage = "https://sshguard.net";
+    changelog = "https://bitbucket.org/sshguard/sshguard/src/v${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = with lib.platforms; linux ++ darwin ++ freebsd ++ netbsd ++ openbsd;
