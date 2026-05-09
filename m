From: "Angelo Delefortrie" <angelo.delefortrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mustang-cli: init at 2.23.1
Date: Sat, 09 May 2026 13:00:03 +0000
Message-ID: <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
In-Reply-To: <518374@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374/commits/ec29e2cd792f7302d91916221255d5393697eb33
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolas Kilian <github@nkilian.org>
---
 pkgs/by-name/mu/mustang-cli/package.nix | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/mu/mustang-cli/package.nix

diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
new file mode 100644
index 000000000000..e0a2dfb28658
--- /dev/null
+++ b/pkgs/by-name/mu/mustang-cli/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  maven,
+  jre_minimal,
+  jdk_headless,
+  makeWrapper,
+  stripJavaArchivesHook,
+  nix-update-script,
+}:
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.desktop"
+      "java.logging"
+    ];
+    jdk = jdk_headless;
+  };
+in
+maven.buildMavenPackage (finalAttrs: {
+  version = "2.23.1";
+  pname = "mustang-cli";
+
+  src = fetchFromGitHub {
+    owner = "ZUGFeRD";
+    repo = "mustangproject";
+    tag = "core-${finalAttrs.version}";
+    hash = "sha256-HhNcmXXwnR2u1hjSeNYfU+j9EdJ+tbXhgWHj1k4eSuw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  mvnHash = "sha256-ekSgGKY3OMFAEM3bNByBXrU3tpbDcbJ0fmCTRz7NIkA=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/Mustang-CLI
+
+    # Upstream hardcodes an incorrect version string in the generated JAR filename, use a glob to match it.
+    # Use correct version when https://github.com/ZUGFeRD/mustangproject/issues/1131 is fixed.
+    install -Dm644 Mustang-CLI/target/Mustang-CLI-*-SNAPSHOT.jar $out/share/Mustang-CLI/Mustang-CLI.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/mustang-cli \
+      --add-flags "-jar $out/share/Mustang-CLI/Mustang-CLI.jar"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=core-(.*)"
+    ];
+  };
+
+  meta = {
+    mainProgram = "mustang-cli";
+    description = "Open Source Java e-Invoicing library, validator and tool (Factur-X/ZUGFeRD, UNCEFACT/CII XRechnung)";
+    homepage = "https://www.mustangproject.org";
+    changelog = "https://github.com/ZUGFeRD/mustangproject/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ angelodlfrtr ];
+  };
+})
