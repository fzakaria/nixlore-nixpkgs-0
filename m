From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exegol: rename to exegol4
Date: Fri, 01 Aug 2025 15:53:19 +0000
Message-ID: <430154.patch.0e15d9a4b993@nixpkgs.nixlore.dev>
In-Reply-To: <430154@nixpkgs.nixlore.dev>
References: <430154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430154/commits/0e15d9a4b993cd3f15ef429d6e539d92ae9412c6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix  | 60 -----------------------------
 pkgs/by-name/ex/exegol4/package.nix | 60 +++++++++++++++++++++++++++++
 2 files changed, 60 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/ex/exegol/package.nix
 create mode 100644 pkgs/by-name/ex/exegol4/package.nix

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
deleted file mode 100644
index fd0b774384bd..000000000000
--- a/pkgs/by-name/ex/exegol/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  fetchPypi,
-  lib,
-  python3Packages,
-  xorg,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "exegol";
-  version = "4.3.11";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-+LnZSFRW7EvG+cPwMStgO6qD4AjOGkLzCarXBrW3Aak=";
-  };
-
-  build-system = with python3Packages; [ pdm-backend ];
-
-  pythonRelaxDeps = [
-    "rich"
-    "argcomplete"
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      pyyaml
-      gitpython
-      docker
-      requests
-      rich
-      argcomplete
-      tzlocal
-    ]
-    ++ [ xorg.xhost ];
-
-  doCheck = true;
-
-  pythonImportsCheck = [ "exegol" ];
-
-  meta = {
-    description = "Fully featured and community-driven hacking environment";
-    longDescription = ''
-      Exegol is a community-driven hacking environment, powerful and yet
-      simple enough to be used by anyone in day to day engagements. Exegol is
-      the best solution to deploy powerful hacking environments securely,
-      easily, professionally. Exegol fits pentesters, CTF players, bug bounty
-      hunters, researchers, beginners and advanced users, defenders, from
-      stylish macOS users and corporate Windows pros to UNIX-like power users.
-    '';
-    homepage = "https://github.com/ThePorgs/Exegol";
-    changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "exegol";
-    maintainers = with lib.maintainers; [
-      _0b11stan
-      charB66
-    ];
-  };
-}
diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
new file mode 100644
index 000000000000..fd0b774384bd
--- /dev/null
+++ b/pkgs/by-name/ex/exegol4/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchPypi,
+  lib,
+  python3Packages,
+  xorg,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "exegol";
+  version = "4.3.11";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+LnZSFRW7EvG+cPwMStgO6qD4AjOGkLzCarXBrW3Aak=";
+  };
+
+  build-system = with python3Packages; [ pdm-backend ];
+
+  pythonRelaxDeps = [
+    "rich"
+    "argcomplete"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      pyyaml
+      gitpython
+      docker
+      requests
+      rich
+      argcomplete
+      tzlocal
+    ]
+    ++ [ xorg.xhost ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "exegol" ];
+
+  meta = {
+    description = "Fully featured and community-driven hacking environment";
+    longDescription = ''
+      Exegol is a community-driven hacking environment, powerful and yet
+      simple enough to be used by anyone in day to day engagements. Exegol is
+      the best solution to deploy powerful hacking environments securely,
+      easily, professionally. Exegol fits pentesters, CTF players, bug bounty
+      hunters, researchers, beginners and advanced users, defenders, from
+      stylish macOS users and corporate Windows pros to UNIX-like power users.
+    '';
+    homepage = "https://github.com/ThePorgs/Exegol";
+    changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "exegol";
+    maintainers = with lib.maintainers; [
+      _0b11stan
+      charB66
+    ];
+  };
+}
