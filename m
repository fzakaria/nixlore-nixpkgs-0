From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] firefox-mobile: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:54 +0000
Message-ID: <538533.patch.fa390e5f38d3@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/fa390e5f38d370043bc88dcea48d32b8f28a7ba6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../browsers/firefox/mobile-config.nix        | 52 -------------------
 pkgs/by-name/fi/firefox-mobile/package.nix    | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/firefox/mobile-config.nix
 create mode 100644 pkgs/by-name/fi/firefox-mobile/package.nix

diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
deleted file mode 100644
index 027be201c3b3..000000000000
--- a/pkgs/applications/networking/browsers/firefox/mobile-config.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  runCommand,
-  fetchFromGitLab,
-  wrapFirefox,
-  firefox-unwrapped,
-}:
-
-let
-  pkg = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
-    repo = "mobile-config-firefox";
-    rev = "4.6.0";
-    hash = "sha256-tISfxN/04spgtKStkkn+zlCtFU6GbtwuZubqpGN2olA=";
-  };
-  mobileConfigDir = runCommand "mobile-config-firefox" { } ''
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
-  '';
-
-  mobileConfigAutoconfig = runCommand "mobile-config-autoconfig.js" { } ''
-    substitute ${pkg}/src/mobile-config-autoconfig.js $out \
-      --replace "/etc/mobile-config-firefox" "${mobileConfigDir}/mobile-config-firefox"
-  '';
-
-  mobileConfigPrefs = runCommand "mobile-config-prefs.js" { } ''
-    # Remove the autoconfig setup lines since we handle that through extraPrefsFiles
-    grep -v "general.config.filename" ${pkg}/src/mobile-config-prefs.js | \
-    grep -v "general.config.obscure_value" | \
-    grep -v "general.config.sandbox_enabled" > $out
-  '';
-in
-wrapFirefox firefox-unwrapped {
-  extraPrefsFiles = [
-    mobileConfigAutoconfig
-    mobileConfigPrefs
-  ];
-
-  extraPoliciesFiles = [
-    "${pkg}/src/policies.json"
-  ];
-}
diff --git a/pkgs/by-name/fi/firefox-mobile/package.nix b/pkgs/by-name/fi/firefox-mobile/package.nix
new file mode 100644
index 000000000000..027be201c3b3
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-mobile/package.nix
@@ -0,0 +1,52 @@
+{
+  runCommand,
+  fetchFromGitLab,
+  wrapFirefox,
+  firefox-unwrapped,
+}:
+
+let
+  pkg = fetchFromGitLab {
+    domain = "gitlab.postmarketos.org";
+    owner = "postmarketOS";
+    repo = "mobile-config-firefox";
+    rev = "4.6.0";
+    hash = "sha256-tISfxN/04spgtKStkkn+zlCtFU6GbtwuZubqpGN2olA=";
+  };
+  mobileConfigDir = runCommand "mobile-config-firefox" { } ''
+    mkdir -p $out/mobile-config-firefox/{common,userChrome,userContent}
+
+    cp ${pkg}/src/common/*.css $out/mobile-config-firefox/common/
+    cp ${pkg}/src/userChrome/*.css $out/mobile-config-firefox/userChrome/
+    cp ${pkg}/src/userContent/*.css $out/mobile-config-firefox/userContent/
+
+    (cd $out/mobile-config-firefox && find common -name "*.css" | sort) >> $out/mobile-config-firefox/userChrome.files
+    (cd $out/mobile-config-firefox && find common -name "*.css" | sort) >> $out/mobile-config-firefox/userContent.files
+
+    (cd $out/mobile-config-firefox && find userChrome -name "*.css" | sort) > $out/mobile-config-firefox/userChrome.files
+    (cd $out/mobile-config-firefox && find userContent -name "*.css" | sort) > $out/mobile-config-firefox/userContent.files
+
+  '';
+
+  mobileConfigAutoconfig = runCommand "mobile-config-autoconfig.js" { } ''
+    substitute ${pkg}/src/mobile-config-autoconfig.js $out \
+      --replace "/etc/mobile-config-firefox" "${mobileConfigDir}/mobile-config-firefox"
+  '';
+
+  mobileConfigPrefs = runCommand "mobile-config-prefs.js" { } ''
+    # Remove the autoconfig setup lines since we handle that through extraPrefsFiles
+    grep -v "general.config.filename" ${pkg}/src/mobile-config-prefs.js | \
+    grep -v "general.config.obscure_value" | \
+    grep -v "general.config.sandbox_enabled" > $out
+  '';
+in
+wrapFirefox firefox-unwrapped {
+  extraPrefsFiles = [
+    mobileConfigAutoconfig
+    mobileConfigPrefs
+  ];
+
+  extraPoliciesFiles = [
+    "${pkg}/src/policies.json"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f898d9e1bba1..bafe27d2fc10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8678,8 +8678,6 @@ with pkgs;
   firefox-beta = wrapFirefox firefox-beta-unwrapped { };
   firefox-devedition = wrapFirefox firefox-devedition-unwrapped { };
 
-  firefox-mobile = callPackage ../applications/networking/browsers/firefox/mobile-config.nix { };
-
   firefox-esr-140 = wrapFirefox firefox-esr-140-unwrapped {
     nameSuffix = "-esr";
     wmClass = "firefox-esr";
