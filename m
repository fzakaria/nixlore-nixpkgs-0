From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LizzieYzy: init at 2.5.3
Date: Tue, 30 Jun 2026 16:19:52 +0000
Message-ID: <537115.patch.4e45d0e051e7@nixpkgs.nixlore.dev>
In-Reply-To: <537115@nixpkgs.nixlore.dev>
References: <537115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537115/commits/4e45d0e051e78de86d50b73721d7dcc4d594f10a
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds LizzieYzy as a package, which is a GUI for the game of Go that
interfaces with various Go Engines (some of which are also packaged in
NixPkgs).
---
 pkgs/by-name/li/lizzieyzy/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/li/lizzieyzy/package.nix

diff --git a/pkgs/by-name/li/lizzieyzy/package.nix b/pkgs/by-name/li/lizzieyzy/package.nix
new file mode 100644
index 000000000000..6b3cfc3a8976
--- /dev/null
+++ b/pkgs/by-name/li/lizzieyzy/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  jre,
+  maven,
+}:
+
+maven.buildMavenPackage (finalAttrs: {
+  pname = "lizzieyzy";
+  version = "2.5.3";
+
+  src = fetchFromGitHub {
+    owner = "yzyray";
+    repo = "lizzieyzy";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-CVRJww1wNO9Ofpq7tu1SpcNL0c4WryhbMeLr2vH6IjQ=";
+  };
+
+  mvnHash = "sha256-07i0HLG00utWEpOF6F1g3pK0yN0QSzZo5ZNBbQgfuPY=";
+
+  nativeBuildInputs = [
+    maven
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/lizzieyzy
+    install -Dm644 target/lizzie-yzy${finalAttrs.version}.jar $out/share/lizzieyzy/lizzie-yzy.jar
+    install -Dm644 target/lizzie-yzy${finalAttrs.version}-shaded.jar $out/share/lizzieyzy/lizzie-yzy-shaded.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/lizzieyzy \
+      --add-flags "-jar $out/share/lizzieyzy/lizzie-yzy-shaded.jar"
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "LizzieYzy is a GUI for Game of Go";
+    mainProgram = "lizzieyzy";
+    longDescription = ''
+      LizzieYzy is a graphical interface that supports multiple Go Engines such
+      as Katago, LeelaZero, Leela, ZenGTP, SAI, Pachi or other GTP engines.
+    '';
+    homepage = "https://github.com/yzyray/lizzieyzy/";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+    ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      omnipotententity
+    ];
+    inherit (jre.meta) platforms;
+  };
+})
