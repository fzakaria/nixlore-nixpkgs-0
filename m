From: "Denilson dos Santos Ebling" <d.ebling8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jol-cli: init at 0.17
Date: Sun, 03 Aug 2025 19:36:02 +0000
Message-ID: <430726.patch.d5144089f445@nixpkgs.nixlore.dev>
In-Reply-To: <430726@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726/commits/d5144089f4457414a34846679fcd0be318b567f1
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jol-cli/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/jo/jol-cli/package.nix

diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
new file mode 100644
index 000000000000..75922f0589b6
--- /dev/null
+++ b/pkgs/by-name/jo/jol-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gitUpdater,
+  jre_headless,
+  makeWrapper,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jol-cli";
+  version = "0.17";
+
+  src = fetchurl {
+    url = "mirror://maven/org/openjdk/jol/jol-cli/${finalAttrs.version}/jol-cli-${finalAttrs.version}-full.jar";
+    hash = "sha256-6ozzG33GwYgQynrq3L56KzUvslAmG4BgzlE+ipnrzRI=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    cp $src $out/share/${finalAttrs.pname}.jar
+    makeWrapper "${jre_headless}/bin/java" $out/bin/jol-cli \
+      --add-flags "-jar $out/share/${finalAttrs.pname}.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/openjdk/jol";
+  };
+
+  meta = {
+    description = "Java Object Layout (JOL)";
+    longDescription = ''
+      JOL (Java Object Layout) is the tiny toolbox to analyze object layout in
+      JVMs. These tools are using Unsafe, JVMTI, and Serviceability Agent (SA)
+      heavily to decode the actual object layout, footprint, and references.
+      This makes JOL much more accurate than other tools relying on heap dumps,
+      specification assumptions, etc.
+    '';
+    homepage = "https://openjdk.org/projects/code-tools/jol/";
+    license = lib.licenses.gpl2ClasspathPlus;
+    mainProgram = "jol-cli";
+    maintainers = with lib.maintainers; [ debling ];
+    platforms = lib.platforms.all;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+})
