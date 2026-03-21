From: "Denperidge" <cat@denperidge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nemo-compare: init at 6.6.0
Date: Sat, 21 Mar 2026 18:33:30 +0000
Message-ID: <502011.patch.379441c37809@nixpkgs.nixlore.dev>
In-Reply-To: <502011@nixpkgs.nixlore.dev>
References: <502011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502011/commits/379441c3780999fef8acf407226b6ec00d8cb11f
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nemo-compare/package.nix | 55 ++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ne/nemo-compare/package.nix

diff --git a/pkgs/by-name/ne/nemo-compare/package.nix b/pkgs/by-name/ne/nemo-compare/package.nix
new file mode 100644
index 000000000000..e40d352adfcc
--- /dev/null
+++ b/pkgs/by-name/ne/nemo-compare/package.nix
@@ -0,0 +1,55 @@
+{
+  python3,
+  pkgs,
+  lib,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "nemo-compare";
+  version = "6.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "nemo-extensions";
+    rev = finalAttrs.version;
+    hash = "sha256-tXeMkaCYnWzg+6ng8Tyg4Ms1aUeE3xiEkQ3tKEX6Vv8=";
+  };
+
+  nativeBuildInputs = with pkgs; [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/nemo-compare";
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  prePatch = ''
+    sed -i "s:/usr/share:share:" setup.py
+    sed -i "s:/usr/bin:bin:" setup.py
+    sed -i "s:/usr/share:$out/share:" src/nemo-compare-preferences
+    sed -i "s:/usr/share:$out/share:" src/nemo-compare.py
+    sed -i "s:\['/usr/bin', '/usr/local/bin'\]:\['/run/current-system/sw/bin/', '/usr/bin', '/usr/local/bin'\]:" src/utils.py
+    sed -i "s@import sys:@import sys:\nsys.path += '${
+      python3.pkgs.makePythonPath [ python3.pkgs.pygobject3 ]
+    }'.split(os.pathsep)@" src/nemo-compare.py
+    sed -i "s@import os@import os\nimport sys\nsys.path += '${
+      python3.pkgs.makePythonPath [ python3.pkgs.pygobject3 ]
+    }'.split(os.pathsep)@" src/nemo-compare-preferences.py
+  '';
+
+  meta = {
+    homepage = "https://github.com/linuxmint/nemo-extensions/tree/master/nemo-compare";
+    description = "Context menu comparison extension for Nemo file manager";
+    longDescription = ''
+      Context menu comparison extension for Nemo file manager
+      When adding this to nemo-with-extensions, you also need to add nemo-python,
+      and a file comparison tool like meld. See the [debian control file for supported comparison tools](https://github.com/linuxmint/nemo-extensions/blob/master/nemo-compare/debian/control)
+    '';
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ denperidge ];
+  };
+})
