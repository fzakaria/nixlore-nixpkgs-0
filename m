From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fail2ban: include fixes for systemd socket activation
Date: Thu, 20 Aug 2026 20:49:59 +0000
Message-ID: <554816.patch.c92580bfac77@nixpkgs.nixlore.dev>
In-Reply-To: <554816@nixpkgs.nixlore.dev>
References: <554816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554816/commits/c92580bfac773deee3b0cea7a89862d7231c49f9
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fail2ban/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index bbfe641c5581..32a161c8edc4 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   python3,
   installShellFiles,
   nixosTests,
@@ -57,6 +58,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   doCheck = false;
 
+  patches = [
+    # fixes for systemd socket activation - remove next release
+    (fetchpatch {
+      url = "https://github.com/fail2ban/fail2ban/commit/403df4a91c8ad8f235a3cb9e17d0cc4d29c2dafd.patch";
+      hash = "sha256-HI/9qaB+TMbRu/2NPwV+kVcYK03YNnzcD+iaBOlM20w=";
+      # causes merge conflicts
+      excludes = [ "ChangeLog" ];
+    })
+  ];
+
   preInstall = ''
     substituteInPlace setup.py --replace /usr/share/doc/ share/doc/
 
