From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: fix mvnHash after maven update
Date: Mon, 16 Nov 2026 02:26:31 +0000
Message-ID: <588854.patch.88b29d46f4d1@nixpkgs.nixlore.dev>
In-Reply-To: <588854@nixpkgs.nixlore.dev>
References: <588854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588854/commits/88b29d46f4d158e86705a166b337cd2d6eb2e12b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyk/package.nix              |  2 +-
 pkgs/by-name/cf/cfr/package.nix               |  2 +-
 pkgs/by-name/co/commafeed/package.nix         |  2 +-
 pkgs/by-name/cr/cryptomator-cli/package.nix   |  2 +-
 pkgs/by-name/fi/filius/package.nix            |  2 +-
 .../binary-file-toolkit.nix                   |  2 +-
 pkgs/by-name/go/gol/package.nix               |  2 +-
 pkgs/by-name/jc/jchempaint/package.nix        |  2 +-
 pkgs/by-name/jm/jmc2obj/package.nix           |  2 +-
 .../default.nix                               |  2 +-
 .../ko/kotlin-interactive-shell/package.nix   |  2 +-
 pkgs/by-name/me/megabasterd/package.nix       |  2 +-
 pkgs/by-name/mm/mmj2/package.nix              |  2 +-
 pkgs/by-name/nz/nzbhydra2/package.nix         |  2 +-
 pkgs/by-name/sl/slipstream/package.nix        |  2 +-
 pkgs/by-name/ti/tinymediamanager/package.nix  |  2 +-
 pkgs/by-name/tr/trimmomatic/package.nix       |  2 +-
 pkgs/by-name/tu/tuxguitar/package.nix         | 19 +++++++------------
 18 files changed, 24 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index 391542d58e39..637860ed31ac 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -36,7 +36,7 @@ let
 
     src = lib.sources.sourceFilesBySuffices ./. [ "pom.xml" ];
 
-    mvnHash = "sha256-TqF23rZP7S+myxhFnHvq5yP0a+kWR4OWjr1BI/6REoA=";
+    mvnHash = "sha256-LuCWlC/0l0cOIZ17cVjROHZGInYxrTKzIqIWXQkTHy8=";
 
     installPhase = ''
       mkdir -p $out/share/java
diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
index 3266e6e9d177..a0cf24f7a2bf 100644
--- a/pkgs/by-name/cf/cfr/package.nix
+++ b/pkgs/by-name/cf/cfr/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage (finalAttrs: {
 
   mvnJdk = jdk11;
 
-  mvnHash = "sha256-uiC3VXGTnZWQY1SMcZOklTUguABbI6U0zocf1aMBMSg=";
+  mvnHash = "sha256-qh8+OBInKVsgKfl/tIl/h0fwiLMXjW8YEF+xrEd2Xjw=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 23577273cc8c..2c612dc46847 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -55,7 +55,7 @@ maven.buildMavenPackage {
 
   pname = "commafeed";
 
-  mvnHash = "sha256-ikhd6X6MuglWPMFNW+Z5aulBqjZMzjEFfy9o6iw2TiA=";
+  mvnHash = "sha256-HxQaFyRngXYq9WaPCSgeTiuAcxwSuZS/9o3HLrDaIsg=";
   mvnJdk = jdk25;
 
   mvnParameters = lib.escapeShellArgs [
diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
index cfaea4a8b777..f9395dcbd7a7 100644
--- a/pkgs/by-name/cr/cryptomator-cli/package.nix
+++ b/pkgs/by-name/cr/cryptomator-cli/package.nix
@@ -27,7 +27,7 @@ maven.buildMavenPackage rec {
 
   mvnJdk = jdk;
   mvnParameters = "-Dmaven.test.skip=true";
-  mvnHash = "sha256-AXAaicphTjw9oIcJOdw0HtfeKsiGMQ/UVckpgqAprfs=";
+  mvnHash = "sha256-ktG/y+m63Yb75X1RlOt1WjmyyWlu88YGta5cdUtNvIE=";
 
   env = {
     APP_VERSION = version;
diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
index ae636c13fe29..806935be79bb 100644
--- a/pkgs/by-name/fi/filius/package.nix
+++ b/pkgs/by-name/fi/filius/package.nix
@@ -19,7 +19,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-LXedyREtdinbxwg4CiC2ei7w5v/bZp8H6vwwHQ3GTwg=";
   };
 
-  mvnHash = "sha256-Gyay4hXaqTjl1OAieWiDe4PDBIh4BY3I51WSN+TY69A=";
+  mvnHash = "sha256-PDBVNU07kCyulPZ3EFUS+RvnLxT/YpNara7RRm4npRM=";
   mvnParameters = "-Plinux";
 
   # tests want to create an X11 window which isn't often feasible
diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix b/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
index 5e878f2c990d..e38420c5be1c 100644
--- a/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-delinker-extension/binary-file-toolkit.nix
@@ -14,7 +14,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-dhWBnieXVsFyBoaCBzQIVo7iLWrO6l5y0v1KK1xC/es=";
   };
 
-  mvnHash = "sha256-vj6TVBN78pQ3C06LVqHK6J5VqZI0fuVBEsmmB+OU7kA=";
+  mvnHash = "sha256-kMOrmkzLfe/V/boTkFKHcsom3A9GHWk5cuQ/AQ3f760=";
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
index 06dbc1b50d39..29efdc88e03f 100644
--- a/pkgs/by-name/go/gol/package.nix
+++ b/pkgs/by-name/go/gol/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-AnPm5Mooww9kAMWLnM36z8DVRGfIIEiqUE65tgNuKm8=";
   };
 
-  mvnHash = "sha256-NIQQYE2PTtLLlub5zXnx+i17qto7oy6HdcbWvTxsehA=";
+  mvnHash = "sha256-2fKzWJWRUXSrrzycnS07tWBW8cUkc4SQ80OB7GG1Sdw=";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
index 176686d86068..b4b021071919 100644
--- a/pkgs/by-name/jc/jchempaint/package.nix
+++ b/pkgs/by-name/jc/jchempaint/package.nix
@@ -22,7 +22,7 @@ maven.buildMavenPackage {
     hash = "sha256-pcHX6PdnD/jkLxAMSV/Ts8VVrK9xy2NWiMVVJ7jTrQc=";
   };
 
-  mvnHash = "sha256-O2Qjpama5lnnbrlIczM0kQvRPxyNHb4IngGUndoVxJA=";
+  mvnHash = "sha256-h7hglCc9SE/bmW5Ts8AUyVviBqO7JN8v6eXBZ43G8UQ=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
index d5d314c8f1b3..1448489599e2 100644
--- a/pkgs/by-name/jm/jmc2obj/package.nix
+++ b/pkgs/by-name/jm/jmc2obj/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-3+vH1pGJ6I4oobb2vk+J5GrOQrSLNoCuBIC9OsWYCj0=";
   };
 
-  mvnHash = "sha256-Bw//GHXmtzrP/tkk9NUijtuLAWeWYKhiVsOoYY9bfYU=";
+  mvnHash = "sha256-hwmQVYByNwD7J17Wbj9E0Qd7QuQRg+365Ww8AoYgr6U=";
 
   mvnParameters = "-Dmaven.gitcommitid.skip=true";
 
diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
index 90fbf9760ac6..2dc693c3996d 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
@@ -15,7 +15,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-zIFWbv02wbf3D6Weyc8N4YM+fFFxnve0ti5yS52KN3c=";
   };
 
-  mvnHash = "sha256-yKLRWqQL8fQna+kmPkQ+RjsPrPr0mkgRWeq5QEel8J8=";
+  mvnHash = "sha256-MZUqNASlU0IdMSvcqezr9Z2xmjbcl9jIw26teawolx4=";
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/ko/kotlin-interactive-shell/package.nix b/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
index 642cd178efdc..647acac36ce6 100644
--- a/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
+++ b/pkgs/by-name/ko/kotlin-interactive-shell/package.nix
@@ -17,7 +17,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-3DTyo7rPswpEVzFkcprT6FD+ITGJ+qCXFKXEGoCK+oE=";
   };
 
-  mvnHash = "sha256-8ahdeF7jfhcgY4lSbonvoNg3aRXgYGvVZWUmYTcrw4U=";
+  mvnHash = "sha256-gTHydUMQMQ0vuPteeXc42Rp25lO6uwNu73c1R/5SxVI=";
   mvnParameters = "compile";
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/me/megabasterd/package.nix b/pkgs/by-name/me/megabasterd/package.nix
index 40897548f75c..f26f8017d3f3 100644
--- a/pkgs/by-name/me/megabasterd/package.nix
+++ b/pkgs/by-name/me/megabasterd/package.nix
@@ -16,7 +16,7 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-H3nW+phtT30nhKIBxlS3CAqVxFIWcBvStbNlnobWEiQ=";
   };
 
-  mvnHash = "sha256-0AJhv+Mr1gflxDXyCDShMhGL7xuMs5V+QLUgc3wbM8o=";
+  mvnHash = "sha256-8QtDidX3ClEJPpebHu7sW+qqFyefi9M2xJeuP9VI+ws=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/mm/mmj2/package.nix b/pkgs/by-name/mm/mmj2/package.nix
index a941369a2809..c0c1b3a46111 100644
--- a/pkgs/by-name/mm/mmj2/package.nix
+++ b/pkgs/by-name/mm/mmj2/package.nix
@@ -25,7 +25,7 @@ maven.buildMavenPackage {
     hash = "sha256-WYBrLY04+bJGzjRMs8LgHnI6lMRhQKyz15DIoLeiE2s=";
   };
 
-  mvnHash = "sha256-KAERtOusjPNitbgjFuVS0OLlUvCoS8oYrbgHZXbPM3M=";
+  mvnHash = "sha256-+RgNVTonrxwKlF/qZy1kA+hbcr0ylr8FjpvE0P0VwpM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index c56c17d91d4d..a5d6ea163d67 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -75,7 +75,7 @@ maven.buildMavenPackage {
   pname = "nzbhydra2";
   inherit version src;
 
-  mvnHash = "sha256-J/yRwJIfonXFOMCuQAQyaDoggpAqSCQ90E0VNb8Cx0k=";
+  mvnHash = "sha256-RkNKiwto4y+B8SXOnrbmK2lL85X+o2wwhU3WvAsu65s=";
 
   # The fetch runs core's tests too, and WebConfigurationTest needs the UI bundle on the classpath.
   mvnFetchExtraArgs.preBuild = ''
diff --git a/pkgs/by-name/sl/slipstream/package.nix b/pkgs/by-name/sl/slipstream/package.nix
index 30682f5b76a4..0cc1bfe2c1fc 100644
--- a/pkgs/by-name/sl/slipstream/package.nix
+++ b/pkgs/by-name/sl/slipstream/package.nix
@@ -20,7 +20,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk;
-  mvnHash = "sha256-GXpLrb+O9/n4OcqU1g8ELQqJN+4nyXN6raGnnAkvQI4=";
+  mvnHash = "sha256-JMbmteiSN2vTd+d9l0T47vl8MnHdAk8m08V1WFOGJfA=";
 
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
index c92f785e99da..0287664e6d26 100644
--- a/pkgs/by-name/ti/tinymediamanager/package.nix
+++ b/pkgs/by-name/ti/tinymediamanager/package.nix
@@ -50,7 +50,7 @@ maven.buildMavenPackage rec {
   pname = "tinyMediaManager";
   version = "5.3.4";
 
-  mvnHash = "sha256-XqRDPSL/6C2cAvi796kSjoQtfmUNLdMONVzw5a1kiuE=";
+  mvnHash = "sha256-9fKSIDQ5MJAeyqzm1SM8vJ2LjPsNW8j6yJUL9U4jtZ4=";
 
   src = fetchFromGitLab {
     owner = "tinyMediaManager";
diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
index d40a8e06b56e..fb8194eb71e9 100644
--- a/pkgs/by-name/tr/trimmomatic/package.nix
+++ b/pkgs/by-name/tr/trimmomatic/package.nix
@@ -19,7 +19,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-pLUjSVePN++G2XZrdKEdobgBO+UD0PZ9wlhSUlZ7na8=";
   };
 
-  mvnHash = "sha256-7P/FjnKER25KcTd4zJlgfAPerP/rqIeg1pHBjp3MLmk=";
+  mvnHash = "sha256-XSY60Z6/i9tc9C4dPRa6/Ldo8xU8smH9bmkBJcapy/I=";
 
   nativeBuildInputs = [
     makeWrapper
diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index bc2bb395a65e..88bcac896f5a 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -57,12 +57,6 @@ let
     jre
     which
   ];
-  # FIXME: Makes hash stable across platforms and convert to a single hash.
-  mvnHashByPlatform = {
-    "x86_64-linux" = "sha256-8uvkatwAjvMkP5yjHtCgqJ0O+vnzjXTDCDHJeVowhwQ=";
-    "aarch64-linux" = "sha256-8uvkatwAjvMkP5yjHtCgqJ0O+vnzjXTDCDHJeVowhwQ=";
-    "aarch64-darwin" = "sha256-GInIr2XG2852aDk1EaGdrgj7qDlioKVLdj8HrP2xgPc=";
-  };
   wrapperArgs = [
     "\${gappsWrapperArgs[@]}"
     "--prefix"
@@ -99,10 +93,7 @@ maven.buildMavenPackage {
 
   mvnJdk = jdk;
 
-  mvnHash = (
-    mvnHashByPlatform.${stdenv.system}
-      or (lib.warn "Missing mvnHash for ${stdenv.system}, using lib.fakeHash" lib.fakeHash)
-  );
+  mvnHash = "sha256-RGUxSR2pKhBBjHF7Num5KIK+anXg+v94L1Vqeuim9kU=";
 
   mvnParameters = mvnParams;
   mvnDepsParameters = mvnParams;
@@ -121,7 +112,7 @@ maven.buildMavenPackage {
         -Dmaven.repo.local=$out/.m2
     '';
     postInstall = ''
-      rm -rf $out/.m2/repository/org/eclipse/swt
+      rm -rf $out/.m2/org/eclipse/swt
       find $out -type f -name "maven-metadata-*.xml" -delete
     '';
   };
@@ -225,7 +216,11 @@ maven.buildMavenPackage {
       ardumont
       mio
     ];
-    platforms = builtins.attrNames mvnHashByPlatform;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "tuxguitar";
   };
 }
