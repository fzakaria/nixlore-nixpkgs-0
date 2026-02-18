From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/44] i3-wk-switch: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:26 +0000
Message-ID: <491803.patch.13918645bab4@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/13918645bab4d856ca06013701a1c8896157d324
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/wk-switch.nix          | 37 -------------------
 pkgs/by-name/i3/i3-wk-switch/package.nix      | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/wk-switch.nix
 create mode 100644 pkgs/by-name/i3/i3-wk-switch/package.nix

diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
deleted file mode 100644
index 41a9523303bb..000000000000
--- a/pkgs/applications/window-managers/i3/wk-switch.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication {
-  pname = "i3-wk-switch";
-  version = "2020-03-18";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "tmfink";
-    repo = "i3-wk-switch";
-    rev = "a618cb8f52120aa8d533bb7c0c8de3ff13b3dc06";
-    sha256 = "0ci0w5igjk5xa8x4rx17cpgmdkamwjmavxhp0vp6213cl93ybjhz";
-  };
-
-  propagatedBuildInputs = with python3Packages; [ i3ipc ];
-
-  dontBuild = true;
-  doCheck = false;
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    cp i3-wk-switch.py "$out/bin/i3-wk-switch"
-  '';
-
-  meta = {
-    description = "XMonad-like workspace switching for i3 and sway";
-    mainProgram = "i3-wk-switch";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-    homepage = "https://travisf.net/i3-wk-switcher";
-  };
-}
diff --git a/pkgs/by-name/i3/i3-wk-switch/package.nix b/pkgs/by-name/i3/i3-wk-switch/package.nix
new file mode 100644
index 000000000000..41a9523303bb
--- /dev/null
+++ b/pkgs/by-name/i3/i3-wk-switch/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "i3-wk-switch";
+  version = "2020-03-18";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "tmfink";
+    repo = "i3-wk-switch";
+    rev = "a618cb8f52120aa8d533bb7c0c8de3ff13b3dc06";
+    sha256 = "0ci0w5igjk5xa8x4rx17cpgmdkamwjmavxhp0vp6213cl93ybjhz";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ i3ipc ];
+
+  dontBuild = true;
+  doCheck = false;
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp i3-wk-switch.py "$out/bin/i3-wk-switch"
+  '';
+
+  meta = {
+    description = "XMonad-like workspace switching for i3 and sway";
+    mainProgram = "i3-wk-switch";
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    homepage = "https://travisf.net/i3-wk-switcher";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ae73fd0c291..2cffaaeac17a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-wk-switch = callPackage ../applications/window-managers/i3/wk-switch.nix { };
-
   workstyle = callPackage ../applications/window-managers/i3/workstyle.nix { };
 
   wmfocus = callPackage ../applications/window-managers/i3/wmfocus.nix { };
