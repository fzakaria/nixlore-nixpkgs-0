From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscanner: init at 1.0.6
Date: Thu, 09 Oct 2025 06:17:41 +0000
Message-ID: <450188.patch.8faa7bbf24fa@nixpkgs.nixlore.dev>
In-Reply-To: <450188@nixpkgs.nixlore.dev>
References: <450188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450188/commits/8faa7bbf24fa14d9c77e5f0fd77d339b861eab9e
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add versionCheck
in contribution to #81418
---
 pkgs/by-name/os/oscanner/package.nix | 77 ++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/os/oscanner/package.nix

diff --git a/pkgs/by-name/os/oscanner/package.nix b/pkgs/by-name/os/oscanner/package.nix
new file mode 100644
index 000000000000..bccff40082eb
--- /dev/null
+++ b/pkgs/by-name/os/oscanner/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  makeWrapper,
+  coreutils,
+  versionCheckHook,
+  jre,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oscanner";
+  version = "1.0.6";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "oscanner";
+    tag = "kali/${finalAttrs.version}-1kali3";
+    hash = "sha256-zb6u01wv+PDQp958qmI54upH+hKk8gltqZHGMEMMA5E=";
+  };
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  sourceRoot = "source";
+
+  # start launcher from share directory which contains jar files
+  postPatch = ''
+    for i in *.sh;do
+      sed -i '4i cd "$(dirname "$(readlink -f "$0")")"/../share/oscanner' "$i"
+    done
+  '';
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -dm755 $out/share/oscanner
+
+    install -D -m644 COPYING $out/share/doc/oscanner/COPYING
+
+    # install launchers
+    install -Dm755 oscanner.sh $out/bin/oscanner
+    install -Dm755 reportviewer.sh $out/bin/reportviewer
+
+    # cleanup before copy
+    rm -f *.exe COPYING oscanner.sh reportviewer.sh
+
+    cp -r . $out/share/oscanner
+
+    for bin in $out/bin/*;do
+      wrapProgram $bin \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            jre
+            coreutils # required for launcher directory switch
+          ]
+        }
+    done
+
+    runHook postInstall
+  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
+  meta = {
+    description = "An Oracle assessment framework developed in Java";
+    homepage = "https://www.kali.org/tools/oscanner/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ makefu ];
+    mainProgram = "oscanner";
+  };
+})
