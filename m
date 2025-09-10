From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npapi_sdk: drop
Date: Wed, 10 Sep 2025 21:01:31 +0000
Message-ID: <441890.patch.1074ba38799d@nixpkgs.nixlore.dev>
In-Reply-To: <441890@nixpkgs.nixlore.dev>
References: <441890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441890/commits/1074ba38799d85d244ae5385ada1157dbbd614b3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ad/adoptopenjdk-icedtea-web/package.nix   |  2 --
 pkgs/by-name/np/npapi_sdk/package.nix         | 25 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/np/npapi_sdk/package.nix

diff --git a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
index 001e25a8ef7c..6c2ef54da46b 100644
--- a/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
+++ b/pkgs/by-name/ad/adoptopenjdk-icedtea-web/package.nix
@@ -10,7 +10,6 @@
   firefox-unwrapped,
   zip,
   pkg-config,
-  npapi_sdk,
   bash,
   bc,
 }:
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     firefox-unwrapped
     zip
-    npapi_sdk
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/np/npapi_sdk/package.nix b/pkgs/by-name/np/npapi_sdk/package.nix
deleted file mode 100644
index a2998c8902ac..000000000000
--- a/pkgs/by-name/np/npapi_sdk/package.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "npapi-sdk";
-
-  version = "0.27.2";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/mgorny/npapi-sdk/downloads/npapi-sdk-${finalAttrs.version}.tar.bz2";
-
-    sha256 = "0xxfcsjmmgbbyl9zwpzdshbx27grj5fnzjfmldmm9apws2yk9gq1";
-  };
-
-  meta = {
-    description = "Bundle of NPAPI headers by Mozilla";
-
-    homepage = "https://bitbucket.org/mgorny/npapi-sdk"; # see also https://github.com/mozilla/npapi-sdk
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 21047e6f24c9..4a6a2e88ebd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1770,6 +1770,7 @@ mapAliases {
   notify-sharp = throw "'notify-sharp' has been removed as it was unmaintained and depends on deprecated dbus-sharp versions"; # Added 2025-08-25
   noto-fonts-emoji = throw "'noto-fonts-emoji' has been renamed to/replaced by 'noto-fonts-color-emoji'"; # Converted to throw 2025-10-27
   noto-fonts-extra = throw "'noto-fonts-extra' has been renamed to/replaced by 'noto-fonts'"; # Converted to throw 2025-10-27
+  npapi_sdk = throw "npapi_sdk has been removed, as upstream has been archived in 2019"; # Added 2026-06-31
   nrpl = throw "'nrpl' has been removed as it depends on pcre, which is deprecated"; # Added 2026-06-25
   NSPlist = throw "'NSPlist' has been renamed to/replaced by 'nsplist'"; # Converted to throw 2025-10-27
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
