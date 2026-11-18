From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unixodbc: enable strictDeps
Date: Wed, 18 Nov 2026 15:15:00 +0000
Message-ID: <589953.patch.e3297def3ee1@nixpkgs.nixlore.dev>
In-Reply-To: <589953@nixpkgs.nixlore.dev>
References: <589953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589953/commits/e3297def3ee17df58bb103ecbd28b7c4e536490d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixodbc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/un/unixodbc/package.nix b/pkgs/by-name/un/unixodbc/package.nix
index 61e98b2a908d..c0d59e827005 100644
--- a/pkgs/by-name/un/unixodbc/package.nix
+++ b/pkgs/by-name/un/unixodbc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   autoreconfHook,
+  libtool,
   fetchFromGitHub,
 }:
 
@@ -20,6 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  buildInputs = [
+    libtool
+  ];
+
+  strictDeps = true;
+
   configureFlags = [
     "--disable-gui"
     "--sysconfdir=/etc"
