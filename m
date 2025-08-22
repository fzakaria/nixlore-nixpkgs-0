From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jive: init at 7.45
Date: Fri, 22 Aug 2025 17:00:36 +0000
Message-ID: <435928.patch.54b5cfa97873@nixpkgs.nixlore.dev>
In-Reply-To: <435928@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928/commits/54b5cfa978739e77b0cbb870f77dfe80bc19ed47
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ji/jive/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ji/jive/package.nix

diff --git a/pkgs/by-name/ji/jive/package.nix b/pkgs/by-name/ji/jive/package.nix
new file mode 100644
index 000000000000..fa5fa418a6d3
--- /dev/null
+++ b/pkgs/by-name/ji/jive/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  jre,
+}:
+stdenv.mkDerivation rec {
+  pname = "jive";
+  version = "7.45";
+
+  src = fetchurl {
+    url = "https://repo.maven.apache.org/maven2/org/tango-controls/Jive/${version}/Jive-${version}-jar-with-dependencies.jar";
+    hash = "sha256-a/I4jMlTVYWN9zNBQnWbvT2MBHItexnwPly1XyOeR8U=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/java
+    cp $src $out/share/java/jive.jar
+    makeWrapper ${jre}/bin/java $out/bin/jive \
+      --add-flags "-classpath $out/share/java/jive.jar jive3.MainPanel"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Standalone JAVA application designed to browse and edit the static TANGO database";
+    homepage = "https://gitlab.com/tango-controls/jive";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.gilice ];
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+}
