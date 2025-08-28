From: "Petr Portnov" <mrjarviscraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] jol: init at 0.17
Date: Thu, 28 Aug 2025 05:04:34 +0000
Message-ID: <437784.patch.b93bc7e2aba7@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/b93bc7e2aba77b4dcb50422e78bc38ea7a3d7ca0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Denilson S. Ebling <d.ebling8@gmail.com>
(cherry picked from commit 1b83b39faa7b89c553b64777be7238800adb9806)
---
 pkgs/by-name/jo/jol/package.nix | 62 +++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/jo/jol/package.nix

diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
new file mode 100644
index 000000000000..b486d4fcfebf
--- /dev/null
+++ b/pkgs/by-name/jo/jol/package.nix
@@ -0,0 +1,62 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+  jre_minimal,
+  makeWrapper,
+  nix-update-script,
+}:
+maven.buildMavenPackage rec {
+  pname = "jol";
+  version = "0.17";
+
+  src = fetchFromGitHub {
+    owner = "OpenJDK";
+    repo = "jol";
+    tag = version;
+    hash = "sha256-ZJFuY2QYB8eUS3y3VRMGGwklCS93HHVkNe/dhyIx0SY=";
+  };
+
+  mvnHash = "sha256-yQfiHlAZZgINGAYVlK5JflWX3d8Axtv1Ke89S7x86G4=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace jol-cli/src/main/java/org/openjdk/jol/Main.java \
+      --replace-fail 'Usage: jol-cli.jar' 'Usage: jol-cli'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 jol-cli/target/jol-cli.jar $out/share/jol-cli/jol-cli.jar
+    makeWrapper ${lib.getExe' jre_minimal "java"} $out/bin/jol-cli \
+      --add-flags "-jar $out/share/jol-cli/jol-cli.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Java Object Layout (JOL)";
+    longDescription = ''
+      JOL (Java Object Layout) is the tiny toolbox to analyze object layout in JVMs.
+      These tools are using Unsafe, JVMTI, and Serviceability Agent (SA) heavily to decode the actual object layout, footprint, and references.
+      This makes JOL much more accurate than other tools relying on heap dumps, specification assumptions, etc.
+    '';
+    homepage = "https://openjdk.org/projects/code-tools/jol/";
+    changelog = "https://github.com/openjdk/jol/releases/tag/${version}";
+    license = lib.licenses.gpl2ClasspathPlus;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+    mainProgram = "jol-cli";
+    maintainers = with lib.maintainers; [
+      debling
+      progrm_jarvis
+    ];
+    inherit (jre_minimal.meta) platforms;
+  };
+}
