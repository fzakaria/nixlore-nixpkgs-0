From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hss: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 15:39:26 +0000
Message-ID: <595623.patch.3a5fba17d570@nixpkgs.nixlore.dev>
In-Reply-To: <595623@nixpkgs.nixlore.dev>
References: <595623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595623/commits/3a5fba17d5703c8b6907e315c583f023eeb7ac6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/hss/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/hs/hss/package.nix b/pkgs/by-name/hs/hss/package.nix
index 3afed755415a..a8f96fe37463 100644
--- a/pkgs/by-name/hs/hss/package.nix
+++ b/pkgs/by-name/hs/hss/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildRubyGem,
   ruby,
+  bashNonInteractive,
   openssh,
 }:
 
@@ -20,6 +21,12 @@ buildRubyGem rec {
   version = "1.1.0";
   source.sha256 = "0zfgsiqy2c99c6hlg69bzj83kn6clkw1jmz6n6xh9ap4hz17blgm";
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  strictDeps = true;
+
   postInstall = ''
     substituteInPlace $GEM_HOME/gems/${gemName}-${version}/bin/hss \
       --replace-fail \
@@ -27,6 +34,8 @@ buildRubyGem rec {
         "'${openssh}/bin/ssh'"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = ''
       A SSH helper that uses regex and fancy expansion to dynamically manage SSH shortcuts.
