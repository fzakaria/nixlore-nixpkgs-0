From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvnBuild: deprecate phases
Date: Tue, 19 Aug 2025 20:25:08 +0000
Message-ID: <435091.patch.2ec5d0b7149a@nixpkgs.nixlore.dev>
In-Reply-To: <435091@nixpkgs.nixlore.dev>
References: <435091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435091/commits/2ec5d0b7149a3f630e82ca7f9f0f4a85cd6809b2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/release/maven-build.nix | 113 +++++++++------------
 1 file changed, 50 insertions(+), 63 deletions(-)

diff --git a/pkgs/build-support/release/maven-build.nix b/pkgs/build-support/release/maven-build.nix
index 7ac95a5e73de..9568db76a461 100644
--- a/pkgs/build-support/release/maven-build.nix
+++ b/pkgs/build-support/release/maven-build.nix
@@ -24,9 +24,8 @@ in
 stdenv.mkDerivation (
   {
     inherit name src;
-    phases = "setupPhase unpackPhase patchPhase mvnCompile ${lib.optionalString doTestCompile "mvnTestCompile mvnTestJar"} ${lib.optionalString doTest "mvnTest"} ${lib.optionalString doJavadoc "mvnJavadoc"} ${lib.optionalString doCheckstyle "mvnCheckstyle"} mvnJar mvnAssembly mvnRelease finalPhase";
 
-    setupPhase = ''
+    preUnpack = ''
       runHook preSetupPhase
 
       mkdir -p $out/nix-support
@@ -37,70 +36,58 @@ stdenv.mkDerivation (
       runHook postSetupPhase
     '';
 
-    mvnCompile = ''
+    buildPhase = ''
       mvn compile ${mvnFlags}
     '';
 
-    mvnTestCompile = ''
-      mvn test-compile ${mvnFlags}
-    '';
-
-    mvnTestJar = ''
-      mvn jar:test-jar ${mvnFlags}
-    '';
-
-    mvnTest = ''
-      mvn test ${mvnFlags}
-
-      if [ -d target/site/cobertura ] ; then
-        echo "report coverage $out/site/cobertura" >> $out/nix-support/hydra-build-products
-      fi
-
-      if [ -d target/surefire-reports ] ; then
-        mvn surefire-report:report-only
-        echo "report coverage $out/site/surefire-report.html" >> $out/nix-support/hydra-build-products
-      fi
-    '';
-
-    mvnJavadoc = ''
-      mvn javadoc:javadoc ${mvnFlags}
-      echo "report javadoc $out/site/apidocs" >> $out/nix-support/hydra-build-products
-    '';
-
-    mvnCheckstyle = ''
-      mvn checkstyle:checkstyle ${mvnFlags}
-      echo "report checkstyle $out/site/checkstyle.html" >> $out/nix-support/hydra-build-products
-    '';
-
-    mvnJar = ''
-      mvn jar:jar ${mvnFlags}
-    '';
-
-    mvnAssembly = ''
-      mvn assembly:assembly -Dmaven.test.skip=true ${mvnFlags}
-    '';
-
-    mvnRelease = ''
-      mkdir -p $out/release
-
-      zip=$(ls target/*.zip| head -1)
-      releaseName=$(basename $zip .zip)
-      releaseName="$releaseName-r${toString src.rev or "0"}"
-      cp $zip $out/release/$releaseName.zip
-
-      echo "$releaseName" > $out/nix-support/hydra-release-name
-
-      ${lib.optionalString doRelease ''
-        echo "file zip $out/release/$releaseName.zip" >> $out/nix-support/hydra-build-products
-      ''}
-    '';
-
-    finalPhase = ''
-      if [ -d target/site ] ; then
-        cp -R target/site $out/
-        echo "report site $out/site" >> $out/nix-support/hydra-build-products
-      fi
-    '';
+    checkPhase =
+      lib.optionalString doTestCompile ''
+        mvn test-compile ${mvnFlags}
+        mvn jar:test-jar ${mvnFlags}
+      ''
+      + lib.optionalString doTest ''
+        mvn test ${mvnFlags}
+
+        if [ -d target/site/cobertura ] ; then
+          echo "report coverage $out/site/cobertura" >> $out/nix-support/hydra-build-products
+        fi
+
+        if [ -d target/surefire-reports ] ; then
+          mvn surefire-report:report-only
+          echo "report coverage $out/site/surefire-report.html" >> $out/nix-support/hydra-build-products
+        fi
+      '';
+
+    installPhase =
+      lib.optionalString doJavadoc ''
+        mvn javadoc:javadoc ${mvnFlags}
+        echo "report javadoc $out/site/apidocs" >> $out/nix-support/hydra-build-products
+      ''
+      + lib.optionalString doCheckstyle ''
+        mvn checkstyle:checkstyle ${mvnFlags}
+        echo "report checkstyle $out/site/checkstyle.html" >> $out/nix-support/hydra-build-products
+      ''
+      + ''
+        mvn jar:jar ${mvnFlags}
+        mvn assembly:assembly -Dmaven.test.skip=true ${mvnFlags}
+
+        mkdir -p $out/release
+        zip=$(ls target/*.zip | head -1)
+        releaseName=$(basename $zip .zip)
+        releaseName="$releaseName-r${toString src.rev or "0"}"
+        cp $zip $out/release/$releaseName.zip
+
+        echo "$releaseName" > $out/nix-support/hydra-release-name
+
+        ${lib.optionalString doRelease ''
+          echo "file zip $out/release/$releaseName.zip" >> $out/nix-support/hydra-build-products
+        ''}
+
+        if [ -d target/site ] ; then
+          cp -R target/site $out/
+          echo "report site $out/site" >> $out/nix-support/hydra-build-products
+        fi
+      '';
   }
   // args
 )
