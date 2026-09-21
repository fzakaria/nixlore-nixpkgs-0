From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.ruida-pa: init at 0.20.4
Date: Mon, 21 Sep 2026 11:48:00 +0000
Message-ID: <565514.patch.f26a45e42ad8@nixpkgs.nixlore.dev>
In-Reply-To: <565514@nixpkgs.nixlore.dev>
References: <565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565514/commits/f26a45e42ad82364ed346ff8993a17d21b859d39
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analyzer for the binary Ruida CNC controller protocol. Needed by
rayforge, which is added in this same pull request.

The distribution is named ruida-pa but installs the ruidadriver package,
hence the pythonImportsCheck.

https://github.com/StevenIsaacs/ruida-pa

Assisted-by: Claude Code (claude-opus-5)
---
 .../python-modules/ruida-pa/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruida-pa/default.nix

diff --git a/pkgs/development/python-modules/ruida-pa/default.nix b/pkgs/development/python-modules/ruida-pa/default.nix
new file mode 100644
index 000000000000..0fd86c48bf3c
--- /dev/null
+++ b/pkgs/development/python-modules/ruida-pa/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  bokeh,
+  pyserial,
+  rpyc,
+  textual,
+}:
+
+buildPythonPackage rec {
+  pname = "ruida-pa";
+  version = "0.20.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ruida_pa";
+    inherit version;
+    hash = "sha256-qvIdg0qkOmIn0ydapleONZHazueO6jzcB+PpsuiW02w=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Upstream wants bokeh >= 3.9; nixpkgs is on 3.8.x and rayforge does not use
+  # the bokeh-backed visualisation.
+  pythonRelaxDeps = [ "bokeh" ];
+
+  dependencies = [
+    bokeh
+    pyserial
+    rpyc
+    textual
+  ];
+
+  # The distribution is named ruida-pa but installs the ruidadriver package.
+  pythonImportsCheck = [ "ruidadriver" ];
+
+  meta = {
+    description = "Analyzer for the binary Ruida CNC controller protocol";
+    homepage = "https://github.com/StevenIsaacs/ruida-pa";
+    license = lib.licenses.mit;
+    mainProgram = "rpa";
+    maintainers = with lib.maintainers; [ kanagawamarcos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89af138c6e56..70c8f6dd3336 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18427,6 +18427,8 @@ self: super: with self; {
 
   ruff-format = callPackage ../development/python-modules/ruff-format { };
 
+  ruida-pa = callPackage ../development/python-modules/ruida-pa { };
+
   rules = callPackage ../development/python-modules/rules { };
 
   rumps = callPackage ../development/python-modules/rumps { };
