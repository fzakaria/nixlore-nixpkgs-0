From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] bitwarden-menu: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:37 +0000
Message-ID: <532002.patch.446f30c7d7c9@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/446f30c7d7c9588e04f744158168fcda1142e386
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0efe0fa3b01d90ded22d58e05749a55917770bb)
---
 .../misc/bitwarden-menu/default.nix           | 38 -------------------
 pkgs/by-name/bi/bitwarden-menu/package.nix    | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/misc/bitwarden-menu/default.nix
 create mode 100644 pkgs/by-name/bi/bitwarden-menu/package.nix

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
deleted file mode 100644
index 930ad053107b..000000000000
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication (finalAttrs: {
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
-  nativeBuildInputs = with python3Packages; [
-    hatch-vcs
-    hatchling
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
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
index 000000000000..930ad053107b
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
+  nativeBuildInputs = with python3Packages; [
+    hatch-vcs
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pynput
+    xdg-base-dirs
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
index 5009f7d19a8f..d79050a0d7db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1428,8 +1428,6 @@ with pkgs;
     bitwarden-directory-connector
     ;
 
-  bitwarden-menu = callPackage ../applications/misc/bitwarden-menu { };
-
   blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
 
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
