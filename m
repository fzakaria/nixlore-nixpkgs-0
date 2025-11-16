From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osmic: init at 0.2-unstable-2025-06-27
Date: Sun, 16 Nov 2025 13:25:11 +0000
Message-ID: <462231.patch.0ea2c472c6a9@nixpkgs.nixlore.dev>
In-Reply-To: <462231@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231/commits/0ea2c472c6a9c3b7153226aacd7903fa40158728
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmic/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/os/osmic/package.nix

diff --git a/pkgs/by-name/os/osmic/package.nix b/pkgs/by-name/os/osmic/package.nix
new file mode 100644
index 000000000000..2bedb8b4107b
--- /dev/null
+++ b/pkgs/by-name/os/osmic/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  python3,
+  unstableGitUpdater,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "osmic";
+  version = "0.2-unstable-2025-06-27";
+
+  src = fetchFromGitHub {
+    owner = "gmgeo";
+    repo = "osmic";
+    rev = "94b418619c72fd2caa0edfa08c7a959ac3f48b2a";
+    hash = "sha256-ipss5d9VL9GVGAb2pS05BzEoti05expnzHdnaO957+g=";
+  };
+
+  nativeBuildInputs = [ python3.pkgs.wrapPython ];
+
+  pythonPath = with python3.pkgs; [
+    lxml
+    pyyaml
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    for category in */; do
+      # font/ holds the icon font, which is SIL OFL rather than CC0, and tools/ the export scripts.
+      case $category in
+        font/ | tools/) continue ;;
+      esac
+      install -Dm444 -t "$out/share/osmic/icons/''${category%/}" "$category"*.svg
+    done
+
+    # The repository holds only the source icons; upstream generates every
+    # derivative collection (padded, recoloured, filtered, sprites) with this
+    # script, driven by a YAML config. See tools/export.md for the format.
+    install -Dm755 tools/export.py "$out/bin/osmic-export"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Clean high quality SVG map icons for OpenStreetMap";
+    homepage = "https://github.com/gmgeo/osmic";
+    license = lib.licenses.cc0;
+    mainProgram = "osmic-export";
+    maintainers = with lib.maintainers; [ LorenzBischof ];
+    teams = [ lib.teams.geospatial ];
+    platforms = lib.platforms.all;
+  };
+}
