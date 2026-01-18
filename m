From: =?utf-8?q?Alja=C5=BE_Mur_Er=C5=BEen?= <aljaz@erzen.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zensical: init at 0.0.15
Date: Sun, 18 Jan 2026 00:04:19 +0000
Message-ID: <481183.patch.acfecd6c5ac7@nixpkgs.nixlore.dev>
In-Reply-To: <481183@nixpkgs.nixlore.dev>
References: <481183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481183/commits/acfecd6c5ac72b4be1c24e61ccd4c2b09eaf5790
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Zensical][1] is a static site generator for documentation, replacing
Material for MkDocs.
This PR adds a package for its CLI, written in Rust and Python.

[1]: https://github.com/zensical/zensical

Co-authored-by: Acid Bong <acidbong@tilde.club>
Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
(cherry picked from commit c254e73904c090bf54d5c642e8ad15fdd88b5e55)
---
 pkgs/by-name/ze/zensical/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ze/zensical/package.nix

diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
new file mode 100644
index 000000000000..b8e890f3115b
--- /dev/null
+++ b/pkgs/by-name/ze/zensical/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchPypi,
+  rustPlatform,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "zensical";
+  version = "0.0.15";
+  pyproject = true;
+
+  # We fetch from PyPi, because GitHub repo does not contain all sources.
+  # The publish process also copies in assets from zensical/ui.
+  # We could combine sources, but then nix-update won't work.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-syAMkbMDcGccULi0qkHCDlX/KBS5AD7iPJtvkjoMGb4=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-Sg4gl23aK6yPZ3Hdi+IzTGnx8wEAkSL0SrKGVdMRJ2s=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    maturinBuildHook
+    cargoSetupHook
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    deepmerge
+    markdown
+    pygments
+    pymdown-extensions
+    pyyaml
+  ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Static site generator for documentation";
+    longDescription = ''
+      Zensical is a modern static site generator designed to simplify
+      building and maintaining project documentation.  It's built by
+      the creators of Material for MkDocs and shares the same core
+      design principles and philosophy – batteries included, easy to
+      use, with powerful customization options.
+    '';
+    homepage = "https://zensical.org";
+    changelog = "https://github.com/zensical/zensical/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aljazerzen ];
+    mainProgram = "zensical";
+  };
+}
