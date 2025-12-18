From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emem: drop
Date: Thu, 18 Dec 2025 10:43:43 +0000
Message-ID: <471970.patch.dcb2b9e09c9e@nixpkgs.nixlore.dev>
In-Reply-To: <471970@nixpkgs.nixlore.dev>
References: <471970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471970/commits/dcb2b9e09c9e017f89e7b7cf9603dca5d57ff4a3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emem/package.nix | 44 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/em/emem/package.nix

diff --git a/pkgs/by-name/em/emem/package.nix b/pkgs/by-name/em/emem/package.nix
deleted file mode 100644
index 064ecbbce211..000000000000
--- a/pkgs/by-name/em/emem/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jdk,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "emem";
-  version = "0.2.50";
-
-  inherit jdk;
-
-  src = fetchurl {
-    url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "18x3s3jrph8k3pc75jgwkfqazygpsx93zjxx68zms58my17cybh1";
-  };
-
-  dontUnpack = true;
-
-  buildPhase = ''
-    mkdir -p $out/bin $out/share/java
-  '';
-
-  installPhase = ''
-        cp $src $out/share/java/${pname}.jar
-
-        cat > $out/bin/${pname} << EOF
-    #! $SHELL
-    $jdk/bin/java -jar $out/share/java/${pname}.jar "\$@"
-    EOF
-
-        chmod +x $out/bin/${pname}
-  '';
-
-  meta = {
-    homepage = "https://github.com/ebzzry/emem";
-    description = "Trivial Markdown to HTML converter";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.epl10;
-    platforms = lib.platforms.unix;
-    mainProgram = "emem";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 16779ae01061..f6c6d8202003 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -557,6 +557,7 @@ mapAliases {
   emacsNativeComp = throw "'emacsNativeComp' has been renamed to/replaced by 'emacs'"; # Converted to throw 2025-10-27
   emanote = throw "'emanote' has been removed due to lack of a Nixpkgs maintainer"; # Added 2025-09-18
   embree2 = throw "embree2 has been removed, as it is unmaintained upstream and depended on tbb_2020"; # Added 2025-09-14
+  emem = throw "'emem' has been removed as it is unused"; # Added 2025-12-18
   emojione = throw "emojione has beem removed, as it has been archived upstream."; # Added 2025-11-06
   EmptyEpsilon = throw "'EmptyEpsilon' has been renamed to/replaced by 'empty-epsilon'"; # Converted to throw 2025-10-27
   emulationstation = throw "emulationstation was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
