From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyshark: hardcode tshark path
Date: Wed, 24 Sep 2025 12:24:25 +0000
Message-ID: <445781.patch.d2228837d67a@nixpkgs.nixlore.dev>
In-Reply-To: <445781@nixpkgs.nixlore.dev>
References: <445781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445781/commits/d2228837d67af5e89df98618f95aceda623467e1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyshark/default.nix        | 20 ++++++-------
 .../pyshark/hardcode-tshark-path.patch        | 30 +++++++++++++++++++
 2 files changed, 39 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyshark/hardcode-tshark-path.patch

diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
index 763a89f84831..3df8c781aaa2 100644
--- a/pkgs/development/python-modules/pyshark/default.nix
+++ b/pkgs/development/python-modules/pyshark/default.nix
@@ -7,9 +7,9 @@
   fetchpatch,
   lxml,
   packaging,
-  py,
   pytestCheckHook,
-  pythonOlder,
+  replaceVars,
+  setuptools,
   termcolor,
   wireshark-cli,
 }:
@@ -17,9 +17,7 @@
 buildPythonPackage rec {
   pname = "pyshark";
   version = "0.6";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KimiNewt";
@@ -37,24 +35,24 @@ buildPythonPackage rec {
       url = "https://github.com/KimiNewt/pyshark/commit/7142c5bf88abcd4c65c81052a00226d6155dda42.patch";
       hash = "sha256-Ti7cwRyYSbF4a4pEEV9FntNevkV/JVXNqACQWzoma7g=";
     })
+    (replaceVars ./hardcode-tshark-path.patch {
+      tshark = lib.getExe' wireshark-cli "tshark";
+    })
   ];
 
   sourceRoot = "${src.name}/src";
 
-  # propagate wireshark, so pyshark can find it when used
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     appdirs
     lxml
     packaging
-    py
     termcolor
-    wireshark-cli
   ];
 
   nativeCheckInputs = [
-    py
     pytestCheckHook
-    wireshark-cli
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/pyshark/hardcode-tshark-path.patch b/pkgs/development/python-modules/pyshark/hardcode-tshark-path.patch
new file mode 100644
index 000000000000..36efd4e0cdb9
--- /dev/null
+++ b/pkgs/development/python-modules/pyshark/hardcode-tshark-path.patch
@@ -0,0 +1,30 @@
+diff --git a/src/pyshark/tshark/tshark.py b/src/pyshark/tshark/tshark.py
+index 73ede9d..17c0488 100644
+--- a/src/pyshark/tshark/tshark.py
++++ b/src/pyshark/tshark/tshark.py
+@@ -47,24 +47,7 @@ def get_process_path(tshark_path=None, process_name="tshark"):
+                                         f"{process_name}.exe" if sys.platform.startswith("win") else process_name)
+         possible_paths.insert(0, user_tshark_path)
+ 
+-    # Windows search order: configuration file"s path, common paths.
+-    if sys.platform.startswith("win"):
+-        for env in ("ProgramFiles(x86)", "ProgramFiles"):
+-            program_files = os.getenv(env)
+-            if program_files is not None:
+-                possible_paths.append(
+-                    os.path.join(program_files, "Wireshark", f"{process_name}.exe")
+-                )
+-    # Linux, etc. search order: configuration file's path, the system's path
+-    else:
+-        os_path = os.getenv(
+-            "PATH",
+-            "/usr/bin:/usr/sbin:/usr/lib/tshark:/usr/local/bin"
+-        )
+-        for path in os_path.split(":"):
+-            possible_paths.append(os.path.join(path, process_name))
+-    if sys.platform.startswith("darwin"):
+-        possible_paths.append(f"/Applications/Wireshark.app/Contents/MacOS/{process_name}")
++    possible_paths.append("@tshark@")
+ 
+     for path in possible_paths:
+         if os.path.exists(path):
