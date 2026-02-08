From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] anonymous-pro-fonts: refactor and rename from anonymousPro
Date: Sun, 08 Feb 2026 11:06:23 +0000
Message-ID: <488280.patch.caa5fc5bebff@nixpkgs.nixlore.dev>
In-Reply-To: <488280@nixpkgs.nixlore.dev>
References: <488280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488280/commits/caa5fc5bebffdafce14df93673bc0172d34541da
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream name is in Title Case, so i took the page title of the
homepage and converted it into kebap-case.
---
 .../an/anonymous-pro-fonts/package.nix        | 41 +++++++++++++++++++
 pkgs/by-name/an/anonymousPro/package.nix      | 41 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 42 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/an/anonymous-pro-fonts/package.nix
 delete mode 100644 pkgs/by-name/an/anonymousPro/package.nix

diff --git a/pkgs/by-name/an/anonymous-pro-fonts/package.nix b/pkgs/by-name/an/anonymous-pro-fonts/package.nix
new file mode 100644
index 000000000000..652889132e9d
--- /dev/null
+++ b/pkgs/by-name/an/anonymous-pro-fonts/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "anonymous-pro-fonts";
+  version = "1.002";
+
+  src = fetchzip {
+    url = "https://www.marksimonson.com/assets/content/fonts/AnonymousPro-${
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }.zip";
+    hash = "sha256-FhyzV4By8XKN9EyukAknzml/7lUuV6Evnt6Ht3H6TUU=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+    install -Dm644 *.txt -t $out/share/doc/AnonymousPro-${finalAttrs.version}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.marksimonson.com/fonts/view/anonymous-pro";
+    description = "TrueType font set intended for source code";
+    longDescription = ''
+      Anonymous Pro (2009) is a family of four fixed-width fonts
+      designed with coding in mind. Anonymous Pro features an
+      international, Unicode-based character set, with support for
+      most Western and Central European Latin-based languages, plus
+      Greek and Cyrillic. It is designed by Mark Simonson.
+    '';
+    maintainers = with lib.maintainers; [ raskin ];
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/an/anonymousPro/package.nix b/pkgs/by-name/an/anonymousPro/package.nix
deleted file mode 100644
index 2936a9f0e402..000000000000
--- a/pkgs/by-name/an/anonymousPro/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchzip,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "anonymouspro";
-  version = "1.002";
-
-  src = fetchzip {
-    url = "https://www.marksimonson.com/assets/content/fonts/AnonymousPro-${
-      lib.replaceStrings [ "." ] [ "_" ] version
-    }.zip";
-    hash = "sha256-FhyzV4By8XKN9EyukAknzml/7lUuV6Evnt6Ht3H6TUU=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.txt -t $out/share/doc/${pname}-${version}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://www.marksimonson.com/fonts/view/anonymous-pro";
-    description = "TrueType font set intended for source code";
-    longDescription = ''
-      Anonymous Pro (2009) is a family of four fixed-width fonts
-      designed with coding in mind. Anonymous Pro features an
-      international, Unicode-based character set, with support for
-      most Western and Central European Latin-based languages, plus
-      Greek and Cyrillic. It is designed by Mark Simonson.
-    '';
-    maintainers = with lib.maintainers; [ raskin ];
-    license = lib.licenses.ofl;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1590f162ed73..00bcfff8f10d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -294,6 +294,7 @@ mapAliases {
   androidndkPkgs_25 = throw "androidndkPkgs_25 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_26 = throw "androidndkPkgs_26 has been removed, as it is EOL"; # Added 2025-08-09
   anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
+  anonymousPro = anonymous-pro-fonts; # Added 2026-02-08
   ansible-language-server = throw "ansible-language-server was removed, because it was unmaintained in nixpkgs."; # Added 2025-09-24
   ansible-later = throw "ansible-later has been discontinued. The author recommends switching to ansible-lint"; # Added 2025-08-24
   ansible_2_16 = throw "ansible_2_16 has been removed, as it is EOL"; # Added 2025-11-10
