From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysbench: pin autoconf at 2.69
Date: Sun, 19 Apr 2026 21:19:39 +0000
Message-ID: <511565.patch.185f1d760652@nixpkgs.nixlore.dev>
In-Reply-To: <511565@nixpkgs.nixlore.dev>
References: <511565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511565/commits/185f1d760652b2d6b06463ad3f67f4e09743cf22
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with autoconf 2.73
---
 pkgs/by-name/sy/sysbench/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/sysbench/package.nix b/pkgs/by-name/sy/sysbench/package.nix
index 05384c0b00c0..e3fdfa2de652 100644
--- a/pkgs/by-name/sy/sysbench/package.nix
+++ b/pkgs/by-name/sy/sysbench/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoconf269,
   autoreconfHook,
   pkg-config,
   libmysqlclient,
@@ -16,7 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sysbench";
   version = "1.0.20";
 
+  # Build fails with autoconf 2.73
   nativeBuildInputs = [
+    autoconf269
     autoreconfHook
     pkg-config
   ];
