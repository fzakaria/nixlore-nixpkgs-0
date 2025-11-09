From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use: init at 7.5.0
Date: Sun, 09 Nov 2025 13:53:30 +0000
Message-ID: <460059.patch.030cbe7e6bd1@nixpkgs.nixlore.dev>
In-Reply-To: <460059@nixpkgs.nixlore.dev>
References: <460059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460059/commits/030cbe7e6bd129422a51a5aff01625adb40575be
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/use/package.nix          | 72 ++++++++++++++++++++++++
 pkgs/by-name/us/use/remove-pom-jfx.patch | 57 +++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/us/use/package.nix
 create mode 100644 pkgs/by-name/us/use/remove-pom-jfx.patch

diff --git a/pkgs/by-name/us/use/package.nix b/pkgs/by-name/us/use/package.nix
new file mode 100644
index 000000000000..61c05229c0d7
--- /dev/null
+++ b/pkgs/by-name/us/use/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  use,
+  coreutils,
+  jdk,
+  makeWrapper,
+  maven,
+}:
+
+let
+  jdk' = jdk.override { enableJavaFX = true; };
+in
+maven.buildMavenPackage rec {
+  pname = "use";
+  version = "7.5.0";
+
+  src = fetchFromGitHub {
+    owner = "useocl";
+    repo = "use";
+    tag = "v${version}";
+    hash = "sha256-FftXEq5HHQ7SVmcKspg3fN37PCYKO6Xq0alAPnoeAXA=";
+  };
+
+  patches = [
+    ./remove-pom-jfx.patch
+  ];
+
+  mvnJdk = jdk';
+
+  mvnHash = "sha256-rYOmlPSkUznx1rC9XjNC8TO6da3zYeseiu0O2No8Gxs=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    gunzip -ck ./use-assembly/target/use-${version}-use-bin.tar.gz | tar -xvf-
+    mv use-${version} $out
+
+    wrapProgram $out/bin/use \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jdk'
+          coreutils # dirname
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = use;
+      command = "use -V";
+    };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
+  };
+
+  meta = {
+    description = "UML-based Specification Environment";
+    homepage = "https://github.com/useocl/use";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "use";
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/us/use/remove-pom-jfx.patch b/pkgs/by-name/us/use/remove-pom-jfx.patch
new file mode 100644
index 000000000000..c2a6a44e795a
--- /dev/null
+++ b/pkgs/by-name/us/use/remove-pom-jfx.patch
@@ -0,0 +1,57 @@
+diff '--color=auto' -ruN a/use-gui/pom.xml b/use-gui/pom.xml
+--- a/use-gui/pom.xml	2025-11-09 18:23:14.302905490 +0100
++++ b/use-gui/pom.xml	2025-11-09 18:24:40.296371651 +0100
+@@ -22,36 +22,6 @@
+             <version>33.5.0-jre</version>
+         </dependency>
+         <dependency>
+-            <groupId>org.openjfx</groupId>
+-            <artifactId>javafx-graphics</artifactId>
+-            <version>21.0.5</version>
+-        </dependency>
+-        <dependency>
+-            <groupId>org.openjfx</groupId>
+-            <artifactId>javafx-controls</artifactId>
+-            <version>21.0.5</version>
+-        </dependency>
+-        <dependency>
+-            <groupId>org.openjfx</groupId>
+-            <artifactId>javafx-fxml</artifactId>
+-            <version>21.0.5</version>
+-        </dependency>
+-        <dependency>
+-            <groupId>org.openjfx</groupId>
+-            <artifactId>javafx-web</artifactId>
+-            <version>21.0.5</version>
+-        </dependency>
+-        <dependency>
+-            <groupId>org.openjfx</groupId>
+-            <artifactId>javafx-media</artifactId>
+-            <version>21.0.5</version>
+-        </dependency>
+-        <dependency>
+-            <groupId>org.openjfx</groupId>
+-            <artifactId>javafx-swing</artifactId>
+-            <version>21.0.5</version>
+-        </dependency>
+-        <dependency>
+             <groupId>org.controlsfx</groupId>
+             <artifactId>controlsfx</artifactId>
+             <version>11.1.1</version>
+@@ -271,14 +241,6 @@
+                     </execution>
+                 </executions>
+             </plugin>
+-            <plugin>
+-                <groupId>org.openjfx</groupId>
+-                <artifactId>javafx-maven-plugin</artifactId>
+-                <version>0.0.8</version>
+-                <configuration>
+-                    <mainClass>org.tzi.use.main.gui.Main</mainClass>
+-                </configuration>
+-            </plugin>
+         </plugins>
+     </build>
+-</project>
+\ Kein Zeilenumbruch am Dateiende.
++</project>
