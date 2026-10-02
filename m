From: "n3tcat" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] interactive-html-bom-inti-cmnb: init at 2.11.2-1
Date: Fri, 02 Oct 2026 11:33:28 +0000
Message-ID: <569413.patch.233f6e782b76@nixpkgs.nixlore.dev>
In-Reply-To: <569413@nixpkgs.nixlore.dev>
References: <569413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569413/commits/233f6e782b76d0741ee8b965d5e53adf46f26d27
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix

diff --git a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
new file mode 100644
index 000000000000..96fcc2a244c4
--- /dev/null
+++ b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
@@ -0,0 +1,63 @@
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
+  version = "2.11.2-1";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "INTI-CMNB";
+    repo = "InteractiveHtmlBom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tz63YBAihjbV+5sDgHS1AYR95pp2OGHcRNiUsFublLA=";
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
+    cp ${kicad.base}/share/kicad/demos/stickhub/StickHub.kicad_pcb .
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
+    ln -s $out/bin/generate_interactive_bom $out/bin/generate_interactive_bom.py
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Interactive HTML BOM generation for KiCad, EasyEDA, Eagle, Fusion360 and Allegro PCB designer";
+    homepage = "https://github.com/INTI-CMNB/InteractiveHtmlBom";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n3tcat ];
+    mainProgram = "generate_interactive_bom.py";
+  };
+})
