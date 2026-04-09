From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutterPackages: don't specify root certs file
Date: Thu, 09 Apr 2026 19:45:10 +0000
Message-ID: <508415.patch.b2eaaff58aaf@nixpkgs.nixlore.dev>
In-Reply-To: <508415@nixpkgs.nixlore.dev>
References: <508415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508415/commits/b2eaaff58aafb2083cb6e2fd250a311789c35a9b
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index eaa6ef2f5bf3..873635415b1e 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -42,7 +42,6 @@
   wrapGAppsHook3,
   writableTmpDirAsHomeHook,
   fd,
-  cacert,
   moreutils,
   writeTextFile,
   supportedTargetFlutterPlatforms,
@@ -297,7 +296,7 @@ stdenv.mkDerivation (finalAttrs: {
         builtins.concatStringsSep " " (map (flag: "-Wl,${flag}") linkerFlags)
       }' \
       ''${gappsWrapperArgs[@]} \
-      --add-flags "--disable-dart-dev --packages='${flutter-tools.pubcache}/package_config.json' --root-certs-file='${cacert}/etc/ssl/certs/ca-bundle.crt' $out/bin/cache/flutter_tools.snapshot"
+      --add-flags "--disable-dart-dev --packages='${flutter-tools.pubcache}/package_config.json' $out/bin/cache/flutter_tools.snapshot"
 
     runHook postInstall
   '';
