From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] your-editor: migrate to by-name
Date: Fri, 17 Jul 2026 22:13:11 +0000
Message-ID: <543072.patch.cb883b2cf733@nixpkgs.nixlore.dev>
In-Reply-To: <543072@nixpkgs.nixlore.dev>
References: <543072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543072/commits/cb883b2cf733e302aa1af0b3d45581992dfd8e39
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/your-editor/default.nix           | 36 -------------------
 pkgs/by-name/yo/your-editor/package.nix       | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/editors/your-editor/default.nix
 create mode 100644 pkgs/by-name/yo/your-editor/package.nix

diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
deleted file mode 100644
index b089cc80c6bc..000000000000
--- a/pkgs/applications/editors/your-editor/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  gccStdenv,
-  fetchFromGitHub,
-}:
-
-gccStdenv.mkDerivation (finalAttrs: {
-  pname = "your-editor";
-  version = "1601";
-
-  src = fetchFromGitHub {
-    owner = "your-editor";
-    repo = "yed";
-    tag = finalAttrs.version;
-    hash = "sha256-pa9ibXyuWq7jRYsn3bGdqvLWbwQO2VYsP6Bk+BayQ8o=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    runHook preInstall
-    patchShebangs install.sh
-    ./install.sh -p $out
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Small and simple terminal editor core that is meant to be extended through a powerful plugin architecture";
-    homepage = "https://your-editor.org/";
-    changelog = "https://github.com/your-editor/yed/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "yed";
-  };
-})
diff --git a/pkgs/by-name/yo/your-editor/package.nix b/pkgs/by-name/yo/your-editor/package.nix
new file mode 100644
index 000000000000..b089cc80c6bc
--- /dev/null
+++ b/pkgs/by-name/yo/your-editor/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  gccStdenv,
+  fetchFromGitHub,
+}:
+
+gccStdenv.mkDerivation (finalAttrs: {
+  pname = "your-editor";
+  version = "1601";
+
+  src = fetchFromGitHub {
+    owner = "your-editor";
+    repo = "yed";
+    tag = finalAttrs.version;
+    hash = "sha256-pa9ibXyuWq7jRYsn3bGdqvLWbwQO2VYsP6Bk+BayQ8o=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+    patchShebangs install.sh
+    ./install.sh -p $out
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Small and simple terminal editor core that is meant to be extended through a powerful plugin architecture";
+    homepage = "https://your-editor.org/";
+    changelog = "https://github.com/your-editor/yed/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "yed";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 370072c60577..0f6d534d1d85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9795,8 +9795,6 @@ with pkgs;
 
   ydiff = with python3.pkgs; toPythonApplication ydiff;
 
-  your-editor = callPackage ../applications/editors/your-editor { };
-
   youtube-dl = with python3Packages; toPythonApplication youtube-dl;
 
   youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
