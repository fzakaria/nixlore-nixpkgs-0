From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-menu: migrate to by-name
Date: Mon, 10 Nov 2025 15:19:23 +0000
Message-ID: <460376.patch.0ed1e1f39214@nixpkgs.nixlore.dev>
In-Reply-To: <460376@nixpkgs.nixlore.dev>
References: <460376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460376/commits/0ed1e1f39214d939d6a0c23307fd6adbde8423cf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitwarden-menu: refactor package

bitwarden-menu: upgrade to unstable

bitwarden-menu: add dmenu to wrapper args
---
 .../misc/bitwarden-menu/default.nix           | 42 ----------------
 pkgs/by-name/bi/bitwarden-menu/package.nix    | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/misc/bitwarden-menu/default.nix
 create mode 100644 pkgs/by-name/bi/bitwarden-menu/package.nix

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
deleted file mode 100644
index 80c87ebac1c7..000000000000
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  hatch-vcs,
-  hatchling,
-  pynput,
-  xdg-base-dirs,
-}:
-
-buildPythonApplication rec {
-  pname = "bitwarden-menu";
-  version = "0.4.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "bitwarden_menu";
-    inherit version;
-    hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
-  };
-
-  nativeBuildInputs = [
-    hatch-vcs
-    hatchling
-  ];
-
-  propagatedBuildInputs = [
-    pynput
-    xdg-base-dirs
-  ];
-
-  doCheck = false;
-
-  meta = {
-    changelog = "https://github.com/firecat53/bitwarden-menu/releases/tag/v${version}";
-    description = "Dmenu/Rofi frontend for managing Bitwarden vaults. Uses the Bitwarden CLI tool to interact with the Bitwarden database";
-    mainProgram = "bwm";
-    homepage = "https://github.com/firecat53/bitwarden-menu";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aman9das ];
-  };
-}
diff --git a/pkgs/by-name/bi/bitwarden-menu/package.nix b/pkgs/by-name/bi/bitwarden-menu/package.nix
new file mode 100644
index 000000000000..22c206c9ac36
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-menu/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  dmenu,
+  menu ? dmenu,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bitwarden-menu";
+  version = "0.4.5-unstable-2025-08-17";
+  pyproject = true;
+
+  # Workaround: strip the suffix so setuptools_scm sees a valid PEP 440 version
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = builtins.elemAt (builtins.split "-" version) 0;
+
+  src = fetchFromGitHub {
+    owner = "firecat53";
+    repo = "bitwarden-menu";
+    rev = "b7567137b8d24edc3b6914d7581df3ec06392ce0";
+    hash = "sha256-gXdq8ublHgqXMr5Up51tLIFcTkntz/a7otMJXeznNDU=";
+  };
+
+  build-system = [
+    python3Packages.hatch-vcs
+    python3Packages.hatchling
+  ];
+
+  dependencies = [
+    python3Packages.pynput
+    python3Packages.xdg-base-dirs
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ dmenu ]}"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/firecat53/bitwarden-menu/releases/tag/v${version}";
+    description = "Dmenu/Rofi frontend for managing Bitwarden vaults. Uses the Bitwarden CLI tool to interact with the Bitwarden database";
+    mainProgram = "bwm";
+    homepage = "https://github.com/firecat53/bitwarden-menu";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.aman9das ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c1113a806bc..181308cc19a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1552,8 +1552,6 @@ with pkgs;
     bitwarden-directory-connector
     ;
 
-  bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
-
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
