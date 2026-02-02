From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] dcnnt: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:03 +0000
Message-ID: <486114.patch.be06328702c8@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/be06328702c895d226ae51c9af6cbf847bdd5c18
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/dc/dcnnt/package.nix | 32 ++++++++++++++++++++++++++++++
 pkgs/servers/dcnnt/default.nix    | 33 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 32 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcnnt/package.nix
 delete mode 100644 pkgs/servers/dcnnt/default.nix

diff --git a/pkgs/by-name/dc/dcnnt/package.nix b/pkgs/by-name/dc/dcnnt/package.nix
new file mode 100644
index 000000000000..94b8eb16446f
--- /dev/null
+++ b/pkgs/by-name/dc/dcnnt/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "dcnnt";
+  version = "0.10.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-73ZLgb5YcXlAOjbKLVv8oqgS6pstBdJxa7LFUgIHpUE=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pycryptodome
+  ];
+
+  meta = {
+    homepage = "https://github.com/cyanomiko/dcnnt-py";
+    description = "UI-less tool to connect Android phone with desktop";
+    longDescription = ''
+      Yet another tool to connect Android phone with desktop similar to
+      KDE Connect.
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ arnoutkroeze ];
+    mainProgram = "dcnnt";
+  };
+})
diff --git a/pkgs/servers/dcnnt/default.nix b/pkgs/servers/dcnnt/default.nix
deleted file mode 100644
index 6f82a28ff33a..000000000000
--- a/pkgs/servers/dcnnt/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildPythonApplication,
-  fetchPypi,
-  lib,
-  pycryptodome,
-}:
-
-buildPythonApplication rec {
-  pname = "dcnnt";
-  version = "0.10.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-73ZLgb5YcXlAOjbKLVv8oqgS6pstBdJxa7LFUgIHpUE=";
-  };
-
-  propagatedBuildInputs = [
-    pycryptodome
-  ];
-
-  meta = {
-    homepage = "https://github.com/cyanomiko/dcnnt-py";
-    description = "UI-less tool to connect Android phone with desktop";
-    longDescription = ''
-      Yet another tool to connect Android phone with desktop similar to
-      KDE Connect.
-    '';
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ arnoutkroeze ];
-    mainProgram = "dcnnt";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e55129ed95ed..cb314c9241a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8196,8 +8196,6 @@ with pkgs;
     erlang = beamMinimalPackages.erlang;
   };
 
-  dcnnt = python3Packages.callPackage ../servers/dcnnt { };
-
   dict = callPackage ../servers/dict {
     flex = flex_2_5_35;
     libmaa = callPackage ../servers/dict/libmaa.nix { };
