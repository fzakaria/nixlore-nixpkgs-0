From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] [26.05] immich-cli_3: init at 3.2.4
Date: Fri, 25 Sep 2026 12:23:27 +0000
Message-ID: <566831.patch.331fa24f0f8c@nixpkgs.nixlore.dev>
In-Reply-To: <566831@nixpkgs.nixlore.dev>
References: <566831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566831/commits/331fa24f0f8c439f1d7b371f08599350147a9af0
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: we are keeping the v2 package in stable
---
 pkgs/by-name/im/immich-cli/package.nix | 2 +-
 pkgs/top-level/all-packages.nix        | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index 14ba58068931..454374fabdae 100644
--- a/pkgs/by-name/im/immich-cli/package.nix
+++ b/pkgs/by-name/im/immich-cli/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  postPatch = ''
+  postPatch = lib.optionalString (lib.versionOlder immich.version "3.0.0") ''
     local -r cli_version="$(jq -r .version cli/package.json)"
     test "$cli_version" = ${finalAttrs.version} \
       || (echo "error: update immich-cli version to $cli_version" && exit 1)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b322bf029b99..0cb4aaf86010 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7739,6 +7739,10 @@ with pkgs;
     theme-spring = callPackage ../servers/icingaweb2/theme-spring { };
   };
 
+  immich-cli_3 = pkgs.immich-cli.override {
+    immich = immich_3;
+  };
+
   inspircdMinimal = inspircd.override { extraModules = [ ]; };
 
   inherit (callPackages ../servers/http/jetty { })
