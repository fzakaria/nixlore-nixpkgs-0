From: "Daisy \"yuria\" van Dongen" <49470794+yuria256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrsc-launcher: init at 5.29.0
Date: Sun, 09 Nov 2025 16:28:29 +0000
Message-ID: <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
In-Reply-To: <460098@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098/commits/8476942144c73ca9bda2883d4e4c6c54f70da5bf
X-GitHub-Login: ArcticNimbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrsc-launcher/package.nix | 48 ++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/op/openrsc-launcher/package.nix

diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
new file mode 100644
index 000000000000..e916cbdb40d5
--- /dev/null
+++ b/pkgs/by-name/op/openrsc-launcher/package.nix
@@ -0,0 +1,48 @@
+{
+  jdk8,
+  ant,
+  makeWrapper,
+  stdenv,
+  fetchFromGitLab,
+  lib,
+}:
+stdenv.mkDerivation rec {
+  pname = "openrsc-launcher";
+  version = "5.29.0";
+  src = fetchFromGitLab {
+    owner = "openrsc";
+    repo = "openrsc";
+    tag = "ORSC-${version}";
+    hash = "sha256-e2VXV0xk0Xx2zQNtg20/PwJmwqHvbZlSUZc0wlPO0vA=";
+  };
+
+  buildInputs = [
+    jdk8
+  ];
+
+  nativeBuildInputs = [
+    ant
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    cd ./PC_Launcher && ant
+    mkdir -p $out/share/pixmaps $out/share/applications
+    cp vet.rsc.OpenRSC.Launcher.svg $out/share/pixmaps
+    cp vet.rsc.OpenRSC.Launcher.desktop $out/share/applications
+    cp OpenRSC.jar $out/share
+    makeWrapper ${jdk8}/bin/java $out/bin/openrsc \
+      --prefix PATH : ${jdk8}/bin \
+      --add-flags "-jar $out/share/OpenRSC.jar --dir ~/.local/share/openrsc --no-update"
+  '';
+
+  JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";
+
+  meta = {
+    description = "Free, open-source launcher for various Classic (2001-2004) RSC servers";
+    homepage = "https://rsc.vet/";
+    license = lib.licenses.agpl3Only;
+    platforms = jdk8.meta.platforms;
+    mainProgram = "openrsc";
+  };
+}
