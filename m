From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] welkin: drop
Date: Thu, 01 Jan 2026 13:35:38 +0000
Message-ID: <475900.patch.c18267df9605@nixpkgs.nixlore.dev>
In-Reply-To: <475900@nixpkgs.nixlore.dev>
References: <475900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475900/commits/c18267df960548e120fd3339c63273350a98d293
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original source is unavaibale.
There's a fork at https://github.com/lukoerfer/welkin
but it's unmaintained for 7 years and isn't very popular.
---
 pkgs/by-name/we/welkin/package.nix | 44 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/we/welkin/package.nix

diff --git a/pkgs/by-name/we/welkin/package.nix b/pkgs/by-name/we/welkin/package.nix
deleted file mode 100644
index 8ccb5fb7de7d..000000000000
--- a/pkgs/by-name/we/welkin/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchsvn,
-  jre,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "welkin";
-  version = "1.1";
-
-  src = fetchsvn {
-    url = "http://simile.mit.edu/repository/welkin";
-    rev = "9638";
-    sha256 = "1bqh3vam7y805xrmdw7k0ckcfwjg88wypxgv3njkkwyn7kxnfnqp";
-  };
-
-  sourceRoot = "${src.name}/tags/${version}";
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre ];
-
-  installPhase = ''
-    mkdir -p $out/{bin,share}
-    cp -R . $out/share
-    cp $out/share/welkin.sh $out/bin/welkin
-    sed -e 's@\./lib/welkin\.jar@'"$out"'/share/lib/welkin.jar@' -i $out/bin/welkin
-    wrapProgram $out/bin/welkin \
-      --set JAVA_HOME ${jre}
-    chmod a+x $out/bin/welkin
-  '';
-
-  meta = {
-    description = "RDF visualizer";
-    maintainers = with lib.maintainers; [
-      raskin
-    ];
-    hydraPlatforms = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.bsd3;
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a0752c4526a3..9ab28f264f13 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1726,6 +1726,7 @@ mapAliases {
   webfontkitgenerator = webfont-bundler; # Added 2025-07-27
   webkitgtk = throw "'webkitgtk' attribute has been removed from nixpkgs, use attribute with ABI version set explicitly"; # Added 2025-06-11
   webkitgtk_4_0 = throw "'webkitgtk_4_0' has been removed, port to `libsoup_3` and switch to `webkitgtk_4_1`"; # Added 2025-10-08
+  welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
   whatsapp-for-linux = throw "'whatsapp-for-linux' has been renamed to/replaced by 'wasistlos'"; # Converted to throw 2025-10-27
   wifi-password = throw "'wifi-password' has been removed as it was unmaintained upstream"; # Added 2025-08-29
   win-pvdrivers = throw "'win-pvdrivers' has been removed as it was subject to the Xen build machine compromise (XSN-01) and has open security vulnerabilities (XSA-468)"; # Added 2025-08-29
