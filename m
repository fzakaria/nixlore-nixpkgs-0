From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/43] bitwarden-menu: migrate to by-name
Date: Mon, 11 May 2026 22:16:07 +0000
Message-ID: <519173.patch.8c0e417bd3c0@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/8c0e417bd3c0df367e30225c9b43837364bfbfa9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bitwarden-menu/default.nix           | 42 -------------------
 pkgs/by-name/bi/bitwarden-menu/package.nix    | 38 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/misc/bitwarden-menu/default.nix
 create mode 100644 pkgs/by-name/bi/bitwarden-menu/package.nix

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
deleted file mode 100644
index ed5ef5cb7112..000000000000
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
-buildPythonApplication (finalAttrs: {
-  pname = "bitwarden-menu";
-  version = "0.4.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "bitwarden_menu";
-    inherit (finalAttrs) version;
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
-    changelog = "https://github.com/firecat53/bitwarden-menu/releases/tag/v${finalAttrs.version}";
-    description = "Dmenu/Rofi frontend for managing Bitwarden vaults. Uses the Bitwarden CLI tool to interact with the Bitwarden database";
-    mainProgram = "bwm";
-    homepage = "https://github.com/firecat53/bitwarden-menu";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aman9das ];
-  };
-})
diff --git a/pkgs/by-name/bi/bitwarden-menu/package.nix b/pkgs/by-name/bi/bitwarden-menu/package.nix
new file mode 100644
index 000000000000..dc508d5bdd4d
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-menu/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "bitwarden-menu";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "bitwarden_menu";
+    inherit (finalAttrs) version;
+    hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.hatch-vcs
+    python3Packages.hatchling
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.pynput
+    python3Packages.xdg-base-dirs
+  ];
+
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/firecat53/bitwarden-menu/releases/tag/v${finalAttrs.version}";
+    description = "Dmenu/Rofi frontend for managing Bitwarden vaults. Uses the Bitwarden CLI tool to interact with the Bitwarden database";
+    mainProgram = "bwm";
+    homepage = "https://github.com/firecat53/bitwarden-menu";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aman9das ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a55eb7106b96..6d9235a60dd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1451,8 +1451,6 @@ with pkgs;
     bitwarden-directory-connector
     ;
 
-  bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
-
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
