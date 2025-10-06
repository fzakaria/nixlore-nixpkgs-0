From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.hatch-build-scripts: init at 1.0.0
Date: Mon, 06 Oct 2025 10:24:14 +0000
Message-ID: <449089.patch.00690cf37482@nixpkgs.nixlore.dev>
In-Reply-To: <449089@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089/commits/00690cf374823d0aef5d527b33e4d7c8e9870dfe
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hatch-build-scripts/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-build-scripts/default.nix

diff --git a/pkgs/development/python-modules/hatch-build-scripts/default.nix b/pkgs/development/python-modules/hatch-build-scripts/default.nix
new file mode 100644
index 000000000000..79b3b5650d8d
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-build-scripts/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+}:
+
+let
+  version = "1.0.0";
+in
+buildPythonPackage {
+  pname = "hatch-build-scripts";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rmorshea";
+    repo = "hatch-build-scripts";
+    tag = "v${version}";
+    hash = "sha256-umqtfUGmmZ/j/E8JY+s6REmDeTYwbcE1jZ7w4nczazs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ hatch-vcs ];
+
+  pythonImportsCheck = [ "hatch_build_scripts" ];
+
+  meta = {
+    description = "Plugin for Hatch that runs build scripts and saves their artifacts";
+    homepage = "https://github.com/rmorshea/hatch-build-scripts";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8ef24a53722..91ab6256234f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6685,6 +6685,8 @@ self: super: with self; {
 
   hatch-babel = callPackage ../development/python-modules/hatch-babel { };
 
+  hatch-build-scripts = callPackage ../development/python-modules/hatch-build-scripts { };
+
   hatch-deps-selector = callPackage ../development/python-modules/hatch-deps-selector { };
 
   hatch-docstring-description =
@@ -16709,6 +16711,8 @@ self: super: with self; {
 
   sarif-tools = callPackage ../development/python-modules/sarif-tools { };
 
+  sasdata = callPackage ../development/python-modules/sasdata { };
+
   sasmodels = callPackage ../development/python-modules/sasmodels { };
 
   sat-tmp = callPackage ../development/python-modules/sat-tmp { };
@@ -18407,6 +18411,8 @@ self: super: with self; {
 
   tbm-utils = callPackage ../development/python-modules/tbm-utils { };
 
+  tccbox = callPackage ../development/python-modules/tccbox { };
+
   tcolorpy = callPackage ../development/python-modules/tcolorpy { };
 
   tcxfile = callPackage ../development/python-modules/tcxfile { };
