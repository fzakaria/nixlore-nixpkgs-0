From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realm-studio: remove
Date: Mon, 07 Dec 2026 10:35:28 +0000
Message-ID: <598699.patch.78c37a30bc7f@nixpkgs.nixlore.dev>
In-Reply-To: <598699@nixpkgs.nixlore.dev>
References: <598699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598699/commits/78c37a30bc7f2c4f84390c3b803119d728cb87ba
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mongodb.com/docs/atlas/device-sdks/deprecation/

> As of September 2024, Atlas Device SDKs are deprecated. Atlas Device
> SDKs reached end-of-life and were removed on September 30, 2025.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/realm-studio/package.nix | 36 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/re/realm-studio/package.nix

diff --git a/pkgs/by-name/re/realm-studio/package.nix b/pkgs/by-name/re/realm-studio/package.nix
deleted file mode 100644
index 8867fd8e200d..000000000000
--- a/pkgs/by-name/re/realm-studio/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-  unzip,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "realm-studio";
-  version = "15.2.1";
-
-  src = fetchurl {
-    url = "https://static.realm.io/downloads/realm-studio/Realm%20Studio-${finalAttrs.version}-mac.zip";
-    hash = "sha256-Vvc432P7VQxCVcS7i7JwOx7ByhX+Ea0Oz7ogvAH8Xoo=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/Applications
-    cp -r "Realm Studio.app" $out/Applications/
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Visual tool to view, edit, and model Realm databases";
-    homepage = "https://www.mongodb.com/docs/atlas/device-sdks/studio/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matteopacini ];
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ecad3581d5e..2c8db650387f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2455,6 +2455,7 @@ mapAliases {
   rdesktop = throw "'rdesktop' has been removed due to a lack of maintenance upstream"; # Added 2026-11-22
   react-native-debugger = throw "'react-native-debugger' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-02
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
+  realm-studio = throw "'realm-studio' has been removed as it is unmaintained upstream, and MongoDB's Atlas Device SDKs (Realm) reached end-of-life in September 2025"; # Added 2026-12-07
   recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
