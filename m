From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icingaweb2: wrap icingacli to include dependencies in ICINGAWEB_LIBDIR
Date: Fri, 19 Sep 2025 16:04:59 +0000
Message-ID: <444387.patch.8b9641c16561@nixpkgs.nixlore.dev>
In-Reply-To: <444387@nixpkgs.nixlore.dev>
References: <444387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444387/commits/8b9641c165616ed6a5ad88a95fee0b8c9c3e511f
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a dir with symlinks (to icingaweb2-{ipl,thirdparty}). Now one can just invoke icingacli without explicitly specifying ICINGAWEB_LIBDIR like this:

ICINGAWEB_LIBDIR="$(nix-build '<nixpkgs>' -A icingaweb2)/share/icinga-php" icingacli

Previously, icingacli without explicit ICINGAWEB_LIBDIR said:

Class "ipl\I18n\GettextTranslator" not found
---
 pkgs/servers/icingaweb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
index 21426808fa70..b8ce95875e87 100644
--- a/pkgs/servers/icingaweb2/default.nix
+++ b/pkgs/servers/icingaweb2/default.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
     ln -s ${icingaweb2-ipl} $out/share/icinga-php/ipl
     ln -s ${icingaweb2-thirdparty} $out/share/icinga-php/vendor
 
-    wrapProgram $out/bin/icingacli --prefix PATH : "${lib.makeBinPath [ php83 ]}"
+    wrapProgram $out/bin/icingacli --prefix PATH : "${lib.makeBinPath [ php83 ]}" --suffix ICINGAWEB_LIBDIR : $out/share/icinga-php
   '';
 
   passthru.tests = { inherit (nixosTests) icingaweb2; };
