From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobile-config-firefox: 4.6.0 -> 5.4.1
Date: Wed, 12 Aug 2026 09:47:38 +0000
Message-ID: <551807.patch.89a6fee552c1@nixpkgs.nixlore.dev>
In-Reply-To: <551807@nixpkgs.nixlore.dev>
References: <551807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551807/commits/89a6fee552c149cc21d7dead06b844ebbbaa95b4
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox/mobile-config.nix        | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
index 027be201c3b3..4866c7ab0c37 100644
--- a/pkgs/applications/networking/browsers/firefox/mobile-config.nix
+++ b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
@@ -10,27 +10,18 @@ let
     domain = "gitlab.postmarketos.org";
     owner = "postmarketOS";
     repo = "mobile-config-firefox";
-    rev = "4.6.0";
-    hash = "sha256-tISfxN/04spgtKStkkn+zlCtFU6GbtwuZubqpGN2olA=";
+    rev = "5.4.1";
+    hash = "sha256-MyhGl1gIjDtNUMLoHz15l5RaJWDcTeBgZl0Gb8WHcUg=";
   };
   mobileConfigDir = runCommand "mobile-config-firefox" { } ''
-    mkdir -p $out/mobile-config-firefox/{common,userChrome,userContent}
-
-    cp ${pkg}/src/common/*.css $out/mobile-config-firefox/common/
-    cp ${pkg}/src/userChrome/*.css $out/mobile-config-firefox/userChrome/
-    cp ${pkg}/src/userContent/*.css $out/mobile-config-firefox/userContent/
-
-    (cd $out/mobile-config-firefox && find common -name "*.css" | sort) >> $out/mobile-config-firefox/userChrome.files
-    (cd $out/mobile-config-firefox && find common -name "*.css" | sort) >> $out/mobile-config-firefox/userContent.files
-
-    (cd $out/mobile-config-firefox && find userChrome -name "*.css" | sort) > $out/mobile-config-firefox/userChrome.files
-    (cd $out/mobile-config-firefox && find userContent -name "*.css" | sort) > $out/mobile-config-firefox/userContent.files
-
+    mkdir -p $out
+    cp -r ${pkg}/src/modules/. $out/
+    cp -r ${pkg}/src/themes $out/
   '';
 
   mobileConfigAutoconfig = runCommand "mobile-config-autoconfig.js" { } ''
     substitute ${pkg}/src/mobile-config-autoconfig.js $out \
-      --replace "/etc/mobile-config-firefox" "${mobileConfigDir}/mobile-config-firefox"
+      --replace-fail "/usr/lib/mobile-config-firefox" "${mobileConfigDir}"
   '';
 
   mobileConfigPrefs = runCommand "mobile-config-prefs.js" { } ''
