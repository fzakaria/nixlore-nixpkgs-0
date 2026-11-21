From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot_pigeonhole: enable strictDeps & structuredAttrs
Date: Sat, 21 Nov 2026 13:25:23 +0000
Message-ID: <591307.patch.167c9eb4aff3@nixpkgs.nixlore.dev>
In-Reply-To: <591307@nixpkgs.nixlore.dev>
References: <591307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591307/commits/167c9eb4aff372a859339b46d4520790fa34b807
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identical output excluding IA hash as verified using diffoscope.
`pkg-config` should obviously be a native input here.
---
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index 1a75cb0711d3..6f1056ab86dc 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dovecot-pigeonhole";
   inherit version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = url {
       inherit (finalAttrs) version;
@@ -43,12 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs src/plugins/settings/settings-get.pl
   '';
 
-  nativeBuildInputs = lib.optional isCurrent perl;
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optional isCurrent perl;
 
   buildInputs = [
     dovecot
     openssl
-    pkg-config
   ]
   ++ lib.optionals (isCurrent && stdenv.hostPlatform.isDarwin) [
     icu75
