From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat-jakartaee-migration: init at 1.0.13
Date: Thu, 05 Nov 2026 07:24:13 +0000
Message-ID: <583495.patch.00383581ef15@nixpkgs.nixlore.dev>
In-Reply-To: <583495@nixpkgs.nixlore.dev>
References: <583495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583495/commits/00383581ef15de0e1685e6a078070ce240a2d5ef
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apache/tomcat-jakartaee-migration
---
 .../to/tomcat-jakartaee-migration/package.nix | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/to/tomcat-jakartaee-migration/package.nix

diff --git a/pkgs/by-name/to/tomcat-jakartaee-migration/package.nix b/pkgs/by-name/to/tomcat-jakartaee-migration/package.nix
new file mode 100644
index 000000000000..8d08c322072d
--- /dev/null
+++ b/pkgs/by-name/to/tomcat-jakartaee-migration/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jre_minimal,
+  makeWrapper,
+}:
+
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.instrument"
+      "java.logging"
+    ];
+  };
+in
+maven.buildMavenPackage (finalAttrs: {
+  pname = "tomcat-jakartaee-migration";
+  version = "1.0.13";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "tomcat-jakartaee-migration";
+    tag = finalAttrs.version;
+    hash = "sha256-0yqE88meMQL/VI7QuaOp6EdkNtMz7QPC3c4brH6KGmw=";
+  };
+
+  mvnHash = "sha256-xed73XcGCdob9RqH7Z8DfzZ3vu2+lQDimdqAlfIyLQk=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 target/jakartaee-migration-${finalAttrs.version}-shaded.jar $out/share/java/jakartaee-migration.jar
+    makeWrapper ${lib.getExe jre} $out/bin/javax2jakarta \
+      --add-flags "-jar $out/share/java/jakartaee-migration.jar"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    echo 'import javax.servlet.http.HttpServlet;' > A.java
+    $out/bin/javax2jakarta A.java B.java
+    grep -q 'import jakarta.servlet.http.HttpServlet;' B.java
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Tool to migrate Java EE applications to Jakarta EE";
+    homepage = "https://github.com/apache/tomcat-jakartaee-migration";
+    changelog = "https://github.com/apache/tomcat-jakartaee-migration/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+    mainProgram = "javax2jakarta";
+    platforms = jre.meta.platforms;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+  };
+})
