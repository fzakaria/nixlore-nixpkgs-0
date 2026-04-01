From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] interactive-html-bom-inti-cmnb: init at 2.11.0-1
Date: Wed, 01 Apr 2026 23:35:44 +0000
Message-ID: <505852.patch.b9838f928c64@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/b9838f928c6463e10bdc2cf33ddc3487c3725b6b
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix

diff --git a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
new file mode 100644
index 000000000000..2c0566cd78ff
--- /dev/null
+++ b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
@@ -0,0 +1,64 @@
+{
+  fetchFromGitHub,
+  lib,
+  kicad,
+  python3Packages,
+  xvfb-run,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "interactive-html-bom-inti-cmnb";
+  version = "2.11.0-1";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "InteractiveHtmlBom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1yjYkNSAuYt1H030Wg9mbmOLuufxzjgshhhWkptbomw=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = [
+    python3Packages.jsonschema
+    python3Packages.wxpython
+    python3Packages.kicad
+  ];
+
+  nativeCheckInputs = [
+    xvfb-run
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ln -s ${kicad.base}/share/kicad/demos/stickhub/StickHub.kicad_pcb .
+    HOME=$(mktemp -d) xvfb-run $out/bin/generate_interactive_bom.py --no-browser StickHub.kicad_pcb
+
+    runHook postCheck
+  '';
+
+  buildPhase = ''
+    python setup.py build
+  '';
+
+  installPhase = ''
+    python setup.py install --prefix=$out
+  '';
+
+  postInstall = ''
+    mv $out/bin/generate_interactive_bom $out/bin/generate_interactive_bom.py
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Interactive HTML BOM generation for KiCad, EasyEDA, Eagle, Fusion360 and Allegro PCB designer";
+    homepage = "https://github.com/INTI-CMNB/InteractiveHtmlBom";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ scd31 ];
+    mainProgram = "generate_interactive_bom.py";
+  };
+})
