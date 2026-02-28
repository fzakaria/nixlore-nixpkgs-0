From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpmml-statsmodels: init at 1.3.13
Date: Sat, 28 Feb 2026 10:34:30 +0000
Message-ID: <495154.patch.0f73a5fd9aa3@nixpkgs.nixlore.dev>
In-Reply-To: <495154@nixpkgs.nixlore.dev>
References: <495154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495154/commits/0f73a5fd9aa371dc70a92e5ec0e4a91cb41ce335
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5 (Anthropic)
---
 .../fix-plugin-versions.patch                 | 48 ++++++++++
 pkgs/by-name/jp/jpmml-statsmodels/package.nix | 89 +++++++++++++++++++
 2 files changed, 137 insertions(+)
 create mode 100644 pkgs/by-name/jp/jpmml-statsmodels/fix-plugin-versions.patch
 create mode 100644 pkgs/by-name/jp/jpmml-statsmodels/package.nix

diff --git a/pkgs/by-name/jp/jpmml-statsmodels/fix-plugin-versions.patch b/pkgs/by-name/jp/jpmml-statsmodels/fix-plugin-versions.patch
new file mode 100644
index 000000000000..e6401c8cb094
--- /dev/null
+++ b/pkgs/by-name/jp/jpmml-statsmodels/fix-plugin-versions.patch
@@ -0,0 +1,48 @@
+--- a/pom.xml	2026-09-23 08:39:16.186418100 +0000
++++ b/pom.xml	2026-09-23 08:39:16.187578276 +0000
+@@ -84,10 +84,45 @@
+ 	</dependencyManagement>
+ 
+ 	<build>
++		<pluginManagement>
++			<plugins>
++				<plugin>
++					<groupId>org.apache.maven.plugins</groupId>
++					<artifactId>maven-compiler-plugin</artifactId>
++					<version>3.14.1</version>
++				</plugin>
++				<plugin>
++					<groupId>org.apache.maven.plugins</groupId>
++					<artifactId>maven-jar-plugin</artifactId>
++					<version>3.5.0</version>
++				</plugin>
++				<plugin>
++					<groupId>org.apache.maven.plugins</groupId>
++					<artifactId>maven-shade-plugin</artifactId>
++					<version>3.6.1</version>
++				</plugin>
++				<plugin>
++					<groupId>org.apache.maven.plugins</groupId>
++					<artifactId>maven-enforcer-plugin</artifactId>
++					<version>3.6.2</version>
++				</plugin>
++				<plugin>
++					<groupId>org.jacoco</groupId>
++					<artifactId>jacoco-maven-plugin</artifactId>
++					<version>0.8.14</version>
++				</plugin>
++				<plugin>
++					<groupId>org.apache.maven.plugins</groupId>
++					<artifactId>maven-resources-plugin</artifactId>
++					<version>3.4.0</version>
++				</plugin>
++			</plugins>
++		</pluginManagement>
+ 		<plugins>
+ 			<plugin>
+ 				<groupId>org.apache.maven.plugins</groupId>
+ 				<artifactId>maven-surefire-plugin</artifactId>
++				<version>3.5.4</version>
+ 				<configuration>
+ 					<systemPropertyVariables>
+ 						<java.util.logging.config.file>src/test/resources/logging.properties</java.util.logging.config.file>
diff --git a/pkgs/by-name/jp/jpmml-statsmodels/package.nix b/pkgs/by-name/jp/jpmml-statsmodels/package.nix
new file mode 100644
index 000000000000..85aff21e7c09
--- /dev/null
+++ b/pkgs/by-name/jp/jpmml-statsmodels/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchFromGitHub,
+  maven,
+  jre_headless,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+
+maven.buildMavenPackage (finalAttrs: {
+  pname = "jpmml-statsmodels";
+  version = "1.3.13";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jpmml";
+    repo = "jpmml-statsmodels";
+    tag = finalAttrs.version;
+    hash = "sha256-QVJhJliHLST5MJV9OZVC+jTk8vV+bUu7i2IL6GSqK34=";
+  };
+
+  mvnHash = "sha256-jhn6qWvM4TZdu3tsaNuyOXdTaIX8scfFvRkeSlPQXH0=";
+
+  # go-offline-maven-plugin only fetches pinned JARs/POMs, not the
+  # ever-changing maven-metadata.xml timestamps, avoiding one source of
+  # hash drift. This does NOT cover unpinned build-plugin versions
+  # (compiler, jar, shade, etc.), which resolve from whatever defaults
+  # ship with nixpkgs' current `maven` and drift on every maven bump —
+  # see fix-plugin-versions.patch, which pins those explicitly.
+  buildOffline = true;
+
+  # go-offline-maven-plugin cannot handle "dynamic" test dependencies
+  # (those resolved at test runtime rather than declared in the POM).
+  # List them explicitly so they end up in the offline repo.
+  manualMvnArtifacts = [
+    "org.apache.maven.surefire:surefire-junit-platform:3.5.4"
+    "org.junit.jupiter:junit-jupiter-engine:5.14.3"
+    "org.junit.platform:junit-platform-launcher:1.14.3"
+    "org.apache.maven.plugins:maven-resources-plugin:3.4.0"
+  ];
+
+  # Pins otherwise-unversioned build plugins (compiler, jar, shade,
+  # enforcer, jacoco, resources, surefire) so they don't drift with
+  # nixpkgs' maven bumps — see comment on buildOffline above.
+  patches = [ ./fix-plugin-versions.patch ];
+
+  mvnParameters = "-B package";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/java" "$out/bin"
+    install -Dm444 \
+      pmml-statsmodels-example/target/pmml-statsmodels-example-executable-${finalAttrs.version}.jar \
+      "$out/share/java/jpmml-statsmodels.jar"
+
+    makeBinaryWrapper ${lib.getExe jre_headless} "$out/bin/jpmml-statsmodels" \
+      --add-flags "-jar $out/share/java/jpmml-statsmodels.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Java library and CLI for converting StatsModels models to PMML";
+    longDescription = ''
+      JPMML-StatsModels converts Python StatsModels fitted model results
+      (serialized as Pickle files) into the Predictive Model Markup Language
+      (PMML) format, enabling deployment of those models on the JVM via
+      JPMML-Evaluator.
+
+      Supported model families include OLS/WLS/QuantReg linear regression,
+      GLMs (Binomial, Gaussian, Poisson), Logit, MNLogit, Poisson count
+      models, OrderedModel, and ARIMA time-series models.
+    '';
+    homepage = "https://github.com/jpmml/jpmml-statsmodels";
+    changelog = "https://github.com/jpmml/jpmml-statsmodels/releases/tag/${finalAttrs.version}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ b-rodrigues ];
+    mainProgram = "jpmml-statsmodels";
+    platforms = platforms.all;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+})
