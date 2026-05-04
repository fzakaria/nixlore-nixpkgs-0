From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reitti: init at 5.0.1
Date: Mon, 04 May 2026 11:12:41 +0000
Message-ID: <516461.patch.563f58660676@nixpkgs.nixlore.dev>
In-Reply-To: <516461@nixpkgs.nixlore.dev>
References: <516461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516461/commits/563f58660676c88f3da2c47e91b0906e4f6b8022
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reitti/package.nix | 101 +++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/re/reitti/package.nix

diff --git a/pkgs/by-name/re/reitti/package.nix b/pkgs/by-name/re/reitti/package.nix
new file mode 100644
index 000000000000..ab00c5aca811
--- /dev/null
+++ b/pkgs/by-name/re/reitti/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  maven,
+  openjdk25,
+  jre25_minimal,
+  fetchFromGitHub,
+  xmlstarlet,
+  jq,
+  makeWrapper,
+  nix-update-script,
+}:
+let
+  jre = jre25_minimal.override {
+    modules = [
+      "java.base"
+      "java.compiler"
+      "java.desktop"
+      "java.instrument"
+      "java.net.http"
+      "java.prefs"
+      "java.rmi"
+      "java.scripting"
+      "java.security.jgss"
+      "java.sql.rowset"
+      "jdk.jfr"
+      "jdk.management"
+      "jdk.net"
+      "jdk.unsupported"
+    ];
+  };
+in
+maven.buildMavenPackage rec {
+  pname = "reitti";
+  version = "5.0.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "dedicatedcode";
+    repo = "reitti";
+    tag = "v${version}";
+    hash = "sha256-+4J9us+8JhIAkE0bWQvo3X3PHVw6wq6h4Jewjrce/Zc=";
+  };
+
+  mvnHash = "sha256-OZ0bDfWRHsZzB0IEmORb48frFBKNpoiT5/HDARXj8iQ=";
+  mvnJdk = openjdk25;
+
+  mvnFlags = "-Dmaven.test.skip=true -DskipTests -Dmaven.gitcommitid.skip=true";
+
+  nativeBuildInputs = [
+    xmlstarlet
+    jq
+    makeWrapper
+  ];
+
+  postPatch = ''
+    NS="http://maven.apache.org/POM/4.0.0"
+
+    xmlstarlet ed -L -N x="$NS" \
+      -d "//x:plugin[x:artifactId='git-commit-id-maven-plugin']" \
+      -d "//x:plugin[x:artifactId='maven-surefire-plugin']" \
+      -d "//x:plugin[x:artifactId='jacoco-maven-plugin']" \
+      pom.xml
+
+    rm -rf src/test
+
+    cat > src/main/resources/git.properties <<EOF
+    git.commit.id.abbrev=nix
+    git.commit.time=unknown
+    git.build.time=unknown
+    git.tags=nix-build
+    EOF
+
+    echo '{"contributors": []}' > src/main/resources/contributors.json
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/java
+    cp target/*.jar $out/share/java/reitti.jar
+
+    mkdir -p $out/bin
+    makeWrapper ${jre}/bin/java $out/bin/reitti \
+      --add-flags "-jar $out/share/java/reitti.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Personal transit tracking application";
+    homepage = "https://github.com/dedicatedcode/reitti";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "reitti";
+    maintainers = with lib.maintainers; [
+      wanderer
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
