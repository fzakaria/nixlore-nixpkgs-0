From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verapdf: pin component versions
Date: Wed, 19 Nov 2025 16:43:58 +0000
Message-ID: <463234.patch.791fac1add2b@nixpkgs.nixlore.dev>
In-Reply-To: <463234@nixpkgs.nixlore.dev>
References: <463234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463234/commits/791fac1add2b55af1198d3b03de620c86e5f2e9a
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, veraPDF uses version ranges for some components.
These versions are pinned to the package version in order to avoid non-reproducibility of the maven dependencies.

fixes #423208
---
 pkgs/by-name/ve/verapdf/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
index 8cade5d819ca..e6d74bc67432 100644
--- a/pkgs/by-name/ve/verapdf/package.nix
+++ b/pkgs/by-name/ve/verapdf/package.nix
@@ -12,7 +12,17 @@ maven.buildMavenPackage rec {
   pname = "verapdf";
   version = "1.28.2";
 
-  mvnParameters = "-pl '!installer' -Dverapdf.timestamp=1980-01-01T00:00:02Z -Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
+  mvnParameters =
+    "-pl '!installer' -Dverapdf.timestamp=1980-01-01T00:00:02Z -Dproject.build.outputTimestamp=1980-01-01T00:00:02Z "
+    +
+      # By default, veraPDF uses version ranges for some components.
+      # These versions are pinned to the package version in order to avoid
+      # non-reproducibility of the maven dependencies.
+      lib.concatMapStringsSep " " (id: "-Dverapdf.${id}.version=${version}") [
+        "library"
+        "pdfbox.validation"
+        "validation"
+      ];
 
   src = fetchFromGitHub {
     owner = "veraPDF";
@@ -23,8 +33,7 @@ maven.buildMavenPackage rec {
 
   patches = [ ./stable-maven-plugins.patch ];
 
-  # FIXME: this hash keeps changing over time??
-  mvnHash = "sha256-+4ccnv0S7K/S2T7KryBJHJBEFrMZSFC7cNf3Kg/wN20=";
+  mvnHash = "sha256-CrpiomKsAyD7SyVzwbjVXy8BoVnkejQVcim+kwVP5Ng=";
 
   nativeBuildInputs = [
     makeWrapper
