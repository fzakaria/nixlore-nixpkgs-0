From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conmon: fix static build
Date: Fri, 02 Oct 2026 16:59:50 +0000
Message-ID: <569510.patch.d49a3bd88c73@nixpkgs.nixlore.dev>
In-Reply-To: <569510@nixpkgs.nixlore.dev>
References: <569510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510/commits/d49a3bd88c73c247cfc1fa3ba1c6f49ec15ebacc
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemdMinimal is unavailable on static hosts, so pkgsStatic.conmon
fails during evaluation. Reuse one systemd availability check to omit the
optional journald dependency and set conmon's supported DISABLE_SYSTEMD
flag whenever systemd is unavailable.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/by-name/co/conmon/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
index 644d8157a5df..441e9b4ac63e 100644
--- a/pkgs/by-name/co/conmon/package.nix
+++ b/pkgs/by-name/co/conmon/package.nix
@@ -11,6 +11,9 @@
   versionCheckHook,
 }:
 
+let
+  withSystemd = lib.meta.availableOn stdenv.hostPlatform systemdMinimal;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "conmon";
   version = "2.2.1";
@@ -37,8 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     libseccomp
-    systemdMinimal
   ]
+  ++ lib.optional withSystemd systemdMinimal
   ++ lib.optionals (!stdenv.hostPlatform.isMusl) [
     glibc
     glibc.static
@@ -47,7 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   # manpage requires building the vendored go-md2man
   makeFlags = [
     "bin/conmon"
-  ];
+  ]
+  ++ lib.optional (!withSystemd) "DISABLE_SYSTEMD=1";
 
   installPhase = ''
     runHook preInstall
