From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fontconfig: build font caches with the alias configuration
Date: Mon, 10 Aug 2026 12:35:39 +0000
Message-ID: <551126.patch.4f38878c28f5@nixpkgs.nixlore.dev>
In-Reply-To: <551126@nixpkgs.nixlore.dev>
References: <551126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551126/commits/4f38878c28f5b0f0f2b97313f818d02b284361a5
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fontconfig 2.18 introduced generic-family matching, which ranks above
weakly bound aliases: a font whose cached generic family is unknown
loses to any font classified into the requested generic family
(typically Noto Sans), even when `fonts.fontconfig.defaultFonts` or
`fonts.fontconfig.aliases` prefer it.

Since fontconfig 2.18.3, the alias configuration determines the generic
family of the aliased fonts in the caches: every `<alias>`/`<prefer>`
pair implicitly generates `<match target="scan">` rules that record the
preferred fonts' generic family when a cache is built [1].

The pre-generated system caches were built from the upstream
configuration and the font directories alone, so the fonts configured in
`52-nixos-default-fonts.conf`, `53-user-aliases.conf` and `local.conf`
were never classified, while competing fonts from the upstream presets
(`60-latin.conf` etc.) were. The store cache also shadows any cache the
user could regenerate, making the aliases ineffective for system fonts,
no matter the fontconfig version.

Add an `extraConfigFiles` argument to `makeFontsCache` and pass the
default fonts, user aliases and local configuration when generating the
caches. This is a no-op for fontconfig <= 2.18.2, where the alias
configuration plays no role at scan time.

Related: https://github.com/NixOS/nixpkgs/issues/541553

[1]: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/a4bacb7103d67ce68655dd3140bfaf5c0bd81a17
---
 nixos/modules/config/fonts/fontconfig.nix                | 9 +++++++++
 .../libraries/fontconfig/make-fonts-cache.nix            | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 16b22841ac14..6bf4462a2f2f 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -48,6 +48,15 @@ let
         pkgs.makeFontsCache {
           inherit fontconfig;
           fontDirectories = config.fonts.packages;
+          # Since fontconfig 2.18.3, the alias configuration determines the
+          # generic family of the aliased fonts in the caches, caches lacking
+          # this classification break generic-family matching for the aliased
+          # fonts.
+          extraConfigFiles = [
+            defaultFontsConf
+            aliases
+          ]
+          ++ lib.optional (cfg.localConf != "") localConf;
         };
       cache = makeCache pkgs.fontconfig;
       cache32 = makeCache pkgs.pkgsi686Linux.fontconfig;
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index 9351a5179226..9abd87291e3a 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -12,6 +12,7 @@ in
 {
   fontconfig ? fontconfig',
   fontDirectories,
+  extraConfigFiles ? [ ],
 }:
 
 let
@@ -33,6 +34,9 @@ runCommand "fc-cache"
     <!DOCTYPE fontconfig SYSTEM 'urn:fontconfig:fonts.dtd'>
     <fontconfig>
       <include>${fontconfig.out}/etc/fonts/fonts.conf</include>
+      ${lib.concatMapStringsSep "\n  " (
+        file: ''<include ignore_missing="yes">${file}</include>''
+      ) extraConfigFiles}
       <cachedir>$out</cachedir>
     EOF
     cat "${fontDirsPath}" >> fonts.conf
