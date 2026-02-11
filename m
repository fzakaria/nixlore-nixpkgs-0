From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opendkim: mark insecure, adopt
Date: Wed, 11 Feb 2026 18:03:57 +0000
Message-ID: <489486.patch.45d67bc48516@nixpkgs.nixlore.dev>
In-Reply-To: <489486@nixpkgs.nixlore.dev>
References: <489486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489486/commits/45d67bc48516752a4c24c01e788ff3abfeb990d7
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendkim/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
index a39efe59c53d..c80d68b098af 100644
--- a/pkgs/by-name/op/opendkim/package.nix
+++ b/pkgs/by-name/op/opendkim/package.nix
@@ -2,13 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
+  autoreconfHook,
   pkg-config,
+  makeWrapper,
   libbsd,
-  openssl,
   libmilter,
-  autoreconfHook,
+  openssl,
   perl,
-  makeWrapper,
   unbound,
 }:
 
@@ -19,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "trusteddomainproject";
     repo = "OpenDKIM";
-    rev = "rel-opendkim-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    sha256 = "0nx3in8sa6xna4vfacj8g60hfzk61jpj2ldag80xzxip9c3rd2pw";
+    tag = "rel-opendkim-${lib.replaceString "." "-" finalAttrs.version}";
+    hash = "sha256-/IqWB0s39t8BeqpRIa8MZn4HgXlIMuU2UbYbpZGNo1s=";
   };
 
   configureFlags = [
@@ -49,11 +50,24 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${openssl.bin}/bin
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=unstable"
+      "--version-regex=rel-opendkim-(\\d+)-(\\d+)-(.*)"
+    ];
+  };
+
   meta = {
     description = "C library for producing DKIM-aware applications and an open source milter for providing DKIM service";
     homepage = "http://www.opendkim.org/";
-    maintainers = [ ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    mainProgram = "opendkim";
+    knownVulnerabilities = [
+      "CVE-2020-35766: Privilege escalation in test suite"
+      "CVE-2022-48521: Specially crafted e-mails can bypass DKIM signature validation"
+      "Upstream OpenDKIM hasn't been updated in years, and is assumed to be unmaintained. Consider using an alternative such as rspamd."
+    ];
+    maintainers = with lib.maintainers; [ maevii ];
   };
 })
