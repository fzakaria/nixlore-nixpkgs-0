From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendataloader-pdf: init at 2.2.1
Date: Wed, 08 Apr 2026 19:43:42 +0000
Message-ID: <508046.patch.8fc614cf5746@nixpkgs.nixlore.dev>
In-Reply-To: <508046@nixpkgs.nixlore.dev>
References: <508046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508046/commits/8fc614cf5746014345cf96a95f55abc7ac78a457
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/opendataloader-pdf/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/op/opendataloader-pdf/package.nix

diff --git a/pkgs/by-name/op/opendataloader-pdf/package.nix b/pkgs/by-name/op/opendataloader-pdf/package.nix
new file mode 100644
index 000000000000..6acbdc30f293
--- /dev/null
+++ b/pkgs/by-name/op/opendataloader-pdf/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  jre,
+}:
+
+maven.buildMavenPackage rec {
+  pname = "opendataloader-pdf";
+  version = "2.2.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "opendataloader-project";
+    repo = "opendataloader-pdf";
+    tag = "v${version}";
+    hash = "sha256-5ZuVe5QIUyklNi7+pWUuUwoOHs/zv9Yv8EAkww0O7tA=";
+  };
+
+  sourceRoot = "${src.name}/java";
+
+  mvnHash = "sha256-op4c5bHt2TY3+aq9oBOhzpyay9Yajo4/Btm0Pscyvzk=";
+  mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 opendataloader-pdf-cli/target/opendataloader-pdf-cli-0.0.0.jar $out/share/opendataloader-pdf-cli/opendataloader-pdf-cli.jar
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe jre} $out/bin/${meta.mainProgram} \
+      --add-flags "-jar $out/share/opendataloader-pdf-cli/opendataloader-pdf-cli.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "PDF Parser for AI-ready data";
+    homepage = "https://github.com/opendataloader-project/opendataloader-pdf";
+    changelog = "https://github.com/opendataloader-project/opendataloader-pdf/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "opendataloader-pdf";
+    platforms = lib.platforms.linux;
+  };
+}
