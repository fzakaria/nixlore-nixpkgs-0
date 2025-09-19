From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icingaweb2: add share/icinga-php/{ipl,vendor}
Date: Fri, 19 Sep 2025 16:04:58 +0000
Message-ID: <444387.patch.7d07eec2c91f@nixpkgs.nixlore.dev>
In-Reply-To: <444387@nixpkgs.nixlore.dev>
References: <444387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444387/commits/7d07eec2c91fc8609be0a52c163fe63b86814022
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are symlinks to icingaweb2-{ipl,thirdparty}. Now one can invoke icingacli like this and it will work at all:

ICINGAWEB_LIBDIR="$(nix-build '<nixpkgs>' -A icingaweb2)/share/icinga-php" icingacli

Just icingacli without ICINGAWEB_LIBDIR says:

Class "ipl\I18n\GettextTranslator" not found
---
 pkgs/servers/icingaweb2/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
index 3bb3c3673381..21426808fa70 100644
--- a/pkgs/servers/icingaweb2/default.nix
+++ b/pkgs/servers/icingaweb2/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   makeWrapper,
   php83,
+  icingaweb2-ipl,
+  icingaweb2-thirdparty,
   nixosTests,
 }:
 
@@ -21,10 +23,13 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out/share
+    mkdir -p $out/share/icinga-php
     cp -ra application bin etc library modules public schema $out
     cp -ra doc $out/share
 
+    ln -s ${icingaweb2-ipl} $out/share/icinga-php/ipl
+    ln -s ${icingaweb2-thirdparty} $out/share/icinga-php/vendor
+
     wrapProgram $out/bin/icingacli --prefix PATH : "${lib.makeBinPath [ php83 ]}"
   '';
 
