From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] tautulli: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:08 +0000
Message-ID: <486114.patch.d93d34d00949@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/d93d34d009493601f8a68078fb899ce2d7467721
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ta/tautulli/package.nix | 61 +++++++++++++++++++++++++++
 pkgs/servers/tautulli/default.nix    | 63 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 61 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/ta/tautulli/package.nix
 delete mode 100644 pkgs/servers/tautulli/default.nix

diff --git a/pkgs/by-name/ta/tautulli/package.nix b/pkgs/by-name/ta/tautulli/package.nix
new file mode 100644
index 000000000000..55785b012d11
--- /dev/null
+++ b/pkgs/by-name/ta/tautulli/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "Tautulli";
+  version = "2.16.1";
+  pyproject = false;
+
+  pythonPath = [ python3Packages.setuptools ];
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+    makeWrapper
+  ];
+
+  src = fetchFromGitHub {
+    owner = "Tautulli";
+    repo = "Tautulli";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-Zct7EhnU5LROO23Joz6OxQTtC9uGZhtceSG+aX6MI2c=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/libexec/tautulli
+    cp -R contrib data lib plexpy Tautulli.py CHANGELOG.md $out/libexec/tautulli
+
+    echo "master" > $out/libexec/tautulli/branch.txt
+    echo "v${finalAttrs.version}" > $out/libexec/tautulli/version.txt
+
+    # Can't just symlink to the main script, since it uses __file__ to
+    # import bundled packages and manage the service
+    makeWrapper $out/libexec/tautulli/Tautulli.py $out/bin/tautulli
+    wrapPythonProgramsIn "$out/libexec/tautulli" "''${pythonPath[*]}"
+
+    # Creat backwards compatibility symlink to bin/plexpy
+    ln -s $out/bin/tautulli $out/bin/plexpy
+
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    $out/bin/tautulli --help
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Python based monitoring and tracking tool for Plex Media Server";
+    homepage = "https://tautulli.com/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ rhoriguchi ];
+  };
+})
diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
deleted file mode 100644
index 4154d066d06a..000000000000
--- a/pkgs/servers/tautulli/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonApplication,
-  setuptools,
-  wrapPython,
-  makeWrapper,
-}:
-
-buildPythonApplication rec {
-  pname = "Tautulli";
-  version = "2.16.1";
-  pyproject = false;
-
-  pythonPath = [ setuptools ];
-  nativeBuildInputs = [
-    wrapPython
-    makeWrapper
-  ];
-
-  src = fetchFromGitHub {
-    owner = "Tautulli";
-    repo = "Tautulli";
-    tag = "v${version}";
-    sha256 = "sha256-Zct7EhnU5LROO23Joz6OxQTtC9uGZhtceSG+aX6MI2c=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/libexec/tautulli
-    cp -R contrib data lib plexpy Tautulli.py CHANGELOG.md $out/libexec/tautulli
-
-    echo "master" > $out/libexec/tautulli/branch.txt
-    echo "v${version}" > $out/libexec/tautulli/version.txt
-
-    # Can't just symlink to the main script, since it uses __file__ to
-    # import bundled packages and manage the service
-    makeWrapper $out/libexec/tautulli/Tautulli.py $out/bin/tautulli
-    wrapPythonProgramsIn "$out/libexec/tautulli" "''${pythonPath[*]}"
-
-    # Creat backwards compatibility symlink to bin/plexpy
-    ln -s $out/bin/tautulli $out/bin/plexpy
-
-    runHook postInstall
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    $out/bin/tautulli --help
-
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Python based monitoring and tracking tool for Plex Media Server";
-    homepage = "https://tautulli.com/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ rhoriguchi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e157ea943269..d02d132978f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3289,8 +3289,6 @@ with pkgs;
 
   tabview = with python3Packages; toPythonApplication tabview;
 
-  tautulli = python3Packages.callPackage ../servers/tautulli { };
-
   inherit (callPackage ../development/tools/pnpm { })
     pnpm_8
     pnpm_9
