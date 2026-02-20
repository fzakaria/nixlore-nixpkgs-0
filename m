From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cropgui: init at 0.9
Date: Fri, 20 Feb 2026 20:57:24 +0000
Message-ID: <492579.patch.f7a26fa27a90@nixpkgs.nixlore.dev>
In-Reply-To: <492579@nixpkgs.nixlore.dev>
References: <492579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492579/commits/f7a26fa27a9037ce2d8846715178ef1712a0f0b7
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cropgui/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/cr/cropgui/package.nix

diff --git a/pkgs/by-name/cr/cropgui/package.nix b/pkgs/by-name/cr/cropgui/package.nix
new file mode 100644
index 000000000000..faf9579e5749
--- /dev/null
+++ b/pkgs/by-name/cr/cropgui/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitea,
+  makeWrapper,
+  libjpeg,
+  exiftool,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "cropgui";
+  version = "0.9";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jepler";
+    repo = "cropgui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pmo36mWTwDzqE5osXUsM3YzOAPXewLjfrDHIg6hCYjY=";
+  };
+
+  pyproject = false;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dependencies = with python3Packages; [
+    pillow
+    tkinter
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/${python3Packages.python.sitePackages}
+    cp *.py $out/${python3Packages.python.sitePackages}
+
+    install -Dm755 cropgui.desktop $out/share/applications/cropgui.desktop
+    install -Dm644 cropgui.png $out/share/icons/hicolor/48x48/apps/cropgui.png
+
+    mkdir -p $out/bin
+    makeWrapper $out/${python3Packages.python.sitePackages}/cropgui.py $out/bin/cropgui \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          libjpeg
+          exiftool
+        ]
+      } \
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Gtk frontend for lossless cropping of jpeg images";
+    homepage = "https://codeberg.org/jepler/cropgui";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.dwoffinden ];
+    mainProgram = "cropgui";
+    platforms = lib.platforms.all;
+  };
+})
