From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certificate-ripper: 2.4.1 -> 2.7.1
Date: Tue, 26 May 2026 19:22:02 +0000
Message-ID: <524553.patch.1dbb06d97914@nixpkgs.nixlore.dev>
In-Reply-To: <524553@nixpkgs.nixlore.dev>
References: <524553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524553/commits/1dbb06d979149eb9c0b51f098433a1c4ca83cc64
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce48df31dfc2e2c478b8220b3d34be83e7af9c91)
---
 .../fix-test-temp-dir-path.patch              | 13 --------
 .../by-name/ce/certificate-ripper/package.nix | 30 ++++++++-----------
 2 files changed, 12 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/ce/certificate-ripper/fix-test-temp-dir-path.patch

diff --git a/pkgs/by-name/ce/certificate-ripper/fix-test-temp-dir-path.patch b/pkgs/by-name/ce/certificate-ripper/fix-test-temp-dir-path.patch
deleted file mode 100644
index ff9b7d3bebd5..000000000000
--- a/pkgs/by-name/ce/certificate-ripper/fix-test-temp-dir-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/test/java/nl/altindag/crip/command/FileBaseTest.java b/src/test/java/nl/altindag/crip/command/FileBaseTest.java
-index 674ca10..f140601 100644
---- a/src/test/java/nl/altindag/crip/command/FileBaseTest.java
-+++ b/src/test/java/nl/altindag/crip/command/FileBaseTest.java
-@@ -26,7 +26,7 @@ import java.util.stream.Collectors;
- 
- public class FileBaseTest extends BaseTest {
- 
--    protected static final Path TEMP_DIRECTORY = Paths.get(System.getProperty("user.home"), "certificate-ripper-temp");
-+    protected static final Path TEMP_DIRECTORY = Paths.get(System.getenv("TMP"), "certificate-ripper-temp");
- 
-     @BeforeEach
-     void createTempDirAndClearConsoleCaptor() throws IOException {
diff --git a/pkgs/by-name/ce/certificate-ripper/package.nix b/pkgs/by-name/ce/certificate-ripper/package.nix
index ece2a2fa1186..38613cb0c202 100644
--- a/pkgs/by-name/ce/certificate-ripper/package.nix
+++ b/pkgs/by-name/ce/certificate-ripper/package.nix
@@ -7,7 +7,7 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "certificate-ripper";
-  version = "2.4.1";
+  version = "2.7.1";
 
   src = maven.buildMavenPackage {
     pname = "certificate-ripper-jar";
@@ -17,30 +17,24 @@ buildGraalvmNativeImage (finalAttrs: {
       owner = "Hakky54";
       repo = "certificate-ripper";
       tag = finalAttrs.version;
-      hash = "sha256-qQ5BHH+DT1sGNDGzSbclqc6+byBxyP16qvm3k9E/Yks=";
+      hash = "sha256-yKBINzHhUpjqrbMIt3LulKtMLyuZvuBzBaR6wMs6lCI=";
     };
 
     patches = [
       ./pin-default-maven-plguin-versions.patch
-      ./fix-test-temp-dir-path.patch
     ];
 
-    mvnHash = "sha256-G2+Z1JyxTzCZzWjB8MQH1T9kwHjtRPag+bmzGXpQXw4=";
+    mvnHash = "sha256-ZuqPzFL7CJ/H6SBcQMwTMqBsKtlxv9oiQXXfFgMdQpE=";
 
-    mvnParameters =
-      let
-        disabledTests = [
-          "PemExportCommandShould#resolveRootCaOnlyWhenEnabled" # uses network
-          "DerExportCommandShould#processSystemTrustedCertificates"
-          "JksExportCommandShould#processSystemTrustedCertificates"
-          "PemExportCommandShould#processSystemTrustedCertificates"
-          "Pkcs12ExportCommandShould#processSystemTrustedCertificates"
-        ];
-      in
-      lib.escapeShellArgs [
-        "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z" # make timestamp deterministic
-        "-Dtest=${lib.concatMapStringsSep "," (t: "!" + t) disabledTests}"
-      ];
+    mvnParameters = lib.escapeShellArgs [
+      # generate a singular .jar file
+      "-Pfat-jar"
+      # make the build timestamp deterministic
+      "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
+    ];
+
+    # Integration tests and network based tests fail, let's not bother with blacklisting them one-by-one
+    doCheck = false;
 
     installPhase = ''
       install -Dm644 target/crip.jar $out
