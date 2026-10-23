From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.tkinter-gl: add GUI test, switch to finalAttrs
Date: Fri, 23 Oct 2026 03:41:52 +0000
Message-ID: <577646.patch.b59f70d5fbff@nixpkgs.nixlore.dev>
In-Reply-To: <577646@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646/commits/b59f70d5fbff3439ddc070e957e7042756f30d4d
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tkinter-gl/default.nix     | 30 ++++++++++++++++---
 .../python-modules/tkinter-gl/square.py       | 29 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 56 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/tkinter-gl/square.py

diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
index 8a4787f025fb..1ecd475152bd 100644
--- a/pkgs/development/python-modules/tkinter-gl/default.nix
+++ b/pkgs/development/python-modules/tkinter-gl/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
   python,
@@ -8,9 +9,13 @@
   tkgl,
   tkinter,
   nix-update-script,
+
+  mesa,
+  pyopengl,
+  xvfb-run,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tkinter-gl";
   version = "1.1";
   pyproject = true;
@@ -18,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "3-manifolds";
     repo = "tkinter_gl";
-    tag = "v${version}_as_released";
+    tag = "v${finalAttrs.version}_as_released";
     hash = "sha256-PNxxjyVGoMw4J/SXWvVITuGMq/HypxUwDkSxeFy2Vag=";
   };
 
@@ -47,6 +52,23 @@ buildPythonPackage rec {
       ln -s ${tkgl}/lib/Tkgl* ${pkgDir}
     '';
 
+  doCheck = stdenv.hostPlatform.isLinux;
+
+  nativeCheckInputs = [
+    xvfb-run
+    pyopengl
+    mesa.llvmpipeHook
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    export HOME=$TMPDIR
+    xvfb-run --auto-display ${python.interpreter} ${./square.py}
+
+    runHook postCheck
+  '';
+
   pythonImportsCheck = [ "tkinter_gl" ];
 
   passthru.updateScript = nix-update-script {
@@ -58,7 +80,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Base class for GL rendering surfaces in tkinter";
-    changelog = "https://github.com/3-manifolds/tkinter_gl/releases/tag/${src.tag}";
+    changelog = "https://github.com/3-manifolds/tkinter_gl/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/3-manifolds/tkinter_gl";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
@@ -66,4 +88,4 @@ buildPythonPackage rec {
       alejo7797
     ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/tkinter-gl/square.py b/pkgs/development/python-modules/tkinter-gl/square.py
new file mode 100644
index 000000000000..5869bf4f06fc
--- /dev/null
+++ b/pkgs/development/python-modules/tkinter-gl/square.py
@@ -0,0 +1,29 @@
+import tkinter
+from tkinter_gl import GLCanvas
+from OpenGL import GL
+
+
+class SquareWidget(GLCanvas):
+    profile = "legacy"
+
+    def draw(self):
+        self.make_current()
+        GL.glClearColor(0, 1, 0, 1)
+        GL.glClear(GL.GL_COLOR_BUFFER_BIT)
+        self.swap_buffers()
+        self.after(500, self.quit)
+
+
+if __name__ == "__main__":
+    root = tkinter.Tk()
+    surface = SquareWidget(root)
+    print("Using OpenGL", surface.gl_version())
+
+    surface.pack(
+        expand=True,
+        fill="both",
+        padx=50,
+        pady=50,
+    )
+
+    root.mainloop()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45935c6f300b..34ac405567a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20931,6 +20931,7 @@ self: super: with self; {
       };
 
   tkinter-gl = callPackage ../development/python-modules/tkinter-gl {
+    inherit (pkgs) mesa;
     inherit (pkgs.tclPackages) tkgl;
   };
 
