From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tkinterdnd2: init at 0.4.3
Date: Fri, 08 May 2026 09:59:48 +0000
Message-ID: <517999.patch.15da34243bd9@nixpkgs.nixlore.dev>
In-Reply-To: <517999@nixpkgs.nixlore.dev>
References: <517999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517999/commits/15da34243bd9de71524f253d2762a520251604b2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tkinterdnd2/default.nix    | 70 +++++++++++++++++++
 .../tkinterdnd2/fix-paths.patch               | 47 +++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/python-modules/tkinterdnd2/default.nix
 create mode 100644 pkgs/development/python-modules/tkinterdnd2/fix-paths.patch

diff --git a/pkgs/development/python-modules/tkinterdnd2/default.nix b/pkgs/development/python-modules/tkinterdnd2/default.nix
new file mode 100644
index 000000000000..194efb0bee03
--- /dev/null
+++ b/pkgs/development/python-modules/tkinterdnd2/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  replaceVars,
+
+  setuptools,
+
+  tcl8Packages,
+  tkinter,
+
+  unittestCheckHook,
+  libxcursor,
+  xvfb,
+}:
+buildPythonPackage rec {
+  pname = "tkinterdnd2";
+  version = "0.4.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Eliav2";
+    repo = "tkinterdnd2";
+    tag = version;
+    hash = "sha256-7+W+H0a6LUmh3822eUk+jTElEV6DGdNqIGF4mH+1AWU=";
+  };
+
+  patches = [
+    (replaceVars ./fix-paths.patch {
+      tkdnd = "${tcl8Packages.tkdnd}/lib";
+    })
+  ];
+
+  postPatch = ''
+    touch tests/__init__.py
+    substituteInPlace tests/test_tkinterdnd2.py \
+      --replace-fail '2.9.2' '${tcl8Packages.tkdnd.version}'
+  '';
+
+  build-system = [ setuptools ];
+  dependencies = [ tkinter ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+    xvfb
+  ];
+
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath [ libxcursor ];
+
+  preCheck = ''
+    export DISPLAY=:$((2000 + $RANDOM % 1000))
+    Xvfb $DISPLAY -screen 5 1024x768x8 &
+    xvfb_pid=$!
+  '';
+
+  postCheck = ''
+    sleep 0.5
+    kill $xvfb_pid
+  '';
+
+  meta = {
+    description = "Fork of wrapper for George Petasis' tkDnD Tk extension version 2";
+    homepage = "https://github.com/Eliav2/tkinterdnd2";
+    changelog = "https://github.com/Eliav2/tkinterdnd2/raw/refs/tags/${version}/changelog.txt";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+}
diff --git a/pkgs/development/python-modules/tkinterdnd2/fix-paths.patch b/pkgs/development/python-modules/tkinterdnd2/fix-paths.patch
new file mode 100644
index 000000000000..020fd4661a0e
--- /dev/null
+++ b/pkgs/development/python-modules/tkinterdnd2/fix-paths.patch
@@ -0,0 +1,47 @@
+diff --git a/tkinterdnd2/TkinterDnD.py b/tkinterdnd2/TkinterDnD.py
+index 5395278..a1ad3a8 100755
+--- a/tkinterdnd2/TkinterDnD.py
++++ b/tkinterdnd2/TkinterDnD.py
+@@ -30,41 +30,7 @@ def _require(tkroot):
+     '''Internal function.'''
+     global TkdndVersion
+     try:
+-        import os
+-        import platform
+-
+-        # On Windows, platform.machine() returns the identifier of the
+-        # *host* architecture, which does not necessarily match the
+-        # architecture of the running python process. For example, when
+-        # running x86 python under x64 Windows, the return value is AMD64;
+-        # when running either x86 or x64 python under arm64 Windows, the
+-        # return value is ARM64. The architecture of the running process
+-        # can be obtained from the PROCESSOR_ARCHITECTURE environment variable,
+-        # which is automatically set by Windows / WOW subsystem.
+-        system = platform.system()
+-        if system=="Windows":
+-            machine = os.environ.get('PROCESSOR_ARCHITECTURE', platform.machine())
+-        else:
+-            machine = platform.machine()
+-
+-        if system=="Darwin" and machine=="arm64":
+-            tkdnd_platform_rep = "osx-arm64"
+-        elif system=="Darwin" and machine=="x86_64":
+-            tkdnd_platform_rep = "osx-x64"
+-        elif system=="Linux" and machine=="aarch64":
+-            tkdnd_platform_rep = "linux-arm64"
+-        elif system=="Linux" and machine=="x86_64":
+-            tkdnd_platform_rep = "linux-x64"
+-        elif system=="Windows" and machine=="ARM64":
+-            tkdnd_platform_rep = "win-arm64"
+-        elif system=="Windows" and machine=="AMD64":
+-            tkdnd_platform_rep = "win-x64"
+-        elif system=="Windows" and machine=="x86":
+-            tkdnd_platform_rep = "win-x86"
+-        else:
+-            raise RuntimeError('Plaform not supported.')
+-
+-        module_path = os.path.join(os.path.dirname(__file__), 'tkdnd', tkdnd_platform_rep)
++        module_path = "@tkdnd@"
+         tkroot.tk.call('lappend', 'auto_path', module_path)
+         TkdndVersion = tkroot.tk.call('package', 'require', 'tkdnd')
+     except tkinter.TclError:
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6764c6b7795e..4b89c71aea1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19551,6 +19551,8 @@ self: super: with self; {
 
   tkinter-gl = callPackage ../development/python-modules/tkinter-gl { };
 
+  tkinterdnd2 = callPackage ../development/python-modules/tkinterdnd2 { };
+
   tld = callPackage ../development/python-modules/tld { };
 
   tldextract = callPackage ../development/python-modules/tldextract { };
