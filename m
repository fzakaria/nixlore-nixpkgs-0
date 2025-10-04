From: "b12f" <git@benjaminbaedorf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cv: init at 0.3.65
Date: Sat, 04 Oct 2025 20:33:16 +0000
Message-ID: <448618.patch.c428c820854b@nixpkgs.nixlore.dev>
In-Reply-To: <448618@nixpkgs.nixlore.dev>
References: <448618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448618/commits/c428c820854b6e20b8ea57a99edd9ba52bd4f7bd
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cv/package.nix | 35 ++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/cv/cv/package.nix

diff --git a/pkgs/by-name/cv/cv/package.nix b/pkgs/by-name/cv/cv/package.nix
new file mode 100644
index 000000000000..94225307435a
--- /dev/null
+++ b/pkgs/by-name/cv/cv/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  php,
+  stdenv,
+  fetchurl,
+  writeShellScriptBin,
+}:
+let
+  phar = stdenv.mkDerivation rec {
+    name = "cv";
+    version = "0.3.65";
+    src = fetchurl {
+      url = "https://download.civicrm.org/cv/cv-${version}.phar";
+      hash = "sha256-4ILEWqx6PDvPM07DdFetBrRwqlOs3kIHNibc8jc78OE=";
+    };
+    phases = [ "installPhase" ];
+    installPhase = ''
+      cp -ra $src $out
+    '';
+  };
+in
+(writeShellScriptBin "cv" ''
+  ${php}/bin/php ${phar} $@
+'').overrideAttrs
+  (oldAttrs: {
+    version = phar.version;
+
+    meta = with lib; {
+      homepage = "https://civicrm.org/";
+      changelog = "https://github.com/civicrm/cv/releases/tag/v${version}";
+      description = "CiviCRM CLI Utility";
+      license = lib.licenses.agpl3Plus;
+      maintainers = [ lib.maintainers.b12f ];
+    };
+  })
