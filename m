From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mustang: init at 2.23.0
Date: Mon, 18 May 2026 19:40:04 +0000
Message-ID: <521687.patch.c33744dfa035@nixpkgs.nixlore.dev>
In-Reply-To: <521687@nixpkgs.nixlore.dev>
References: <521687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521687/commits/c33744dfa0356ef629d7c1bf11cc50c2f6d4c4e3
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mustang/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/mu/mustang/package.nix

diff --git a/pkgs/by-name/mu/mustang/package.nix b/pkgs/by-name/mu/mustang/package.nix
new file mode 100644
index 000000000000..db4738a333f1
--- /dev/null
+++ b/pkgs/by-name/mu/mustang/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  maven,
+  makeWrapper,
+  stripJavaArchivesHook,
+  jre,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  pname = "mustang";
+  version = "2.23.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ZUGFeRD";
+    repo = "mustangproject";
+    tag = "core-${finalAttrs.version}";
+    hash = "sha256-c9bj0aPS49xEPWCe/0jtRTnRwrP4BXypCPvjn3+LGyU=";
+  };
+
+  # The pom at the 2.23 tag wasn't updated, so patch it manually to actually match the version
+  postPatch = ''
+    substituteInPlace pom.xml library/pom.xml validator/pom.xml Mustang-CLI/pom.xml \
+      --replace-fail 2.22.1-SNAPSHOT ${finalAttrs.version}
+  '';
+
+  mvnHash = "sha256-ekSgGKY3OMFAEM3bNByBXrU3tpbDcbJ0fmCTRz7NIkA=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 Mustang-CLI/target/Mustang-CLI-${finalAttrs.version}.jar $out/share/java/Mustang-CLI.jar
+    install -Dm644 library/target/library-${finalAttrs.version}.jar $out/share/java/library.jar
+    install -Dm644 validator/target/validator-${finalAttrs.version}.jar $out/share/java/validator.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/mustang \
+      --argv0 Mustang \
+      --add-flags "-jar $out/share/java/Mustang-CLI.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open-source Java library and CLI for ZUGFeRD/Factur-X/XRechnung electronic invoices";
+    homepage = "https://www.mustangproject.org/";
+    changelog = "https://github.com/ZUGFeRD/mustangproject/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "mustang";
+    maintainers = with lib.maintainers; [ kilyanni ];
+    inherit (jre.meta) platforms;
+  };
+})
