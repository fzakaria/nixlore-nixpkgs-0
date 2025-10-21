From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/32] greg: move to by-name/
Date: Tue, 21 Oct 2025 00:10:40 +0000
Message-ID: <454032.patch.a62102d5d241@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/a62102d5d241004d71e7ba4a4b682745c75d6186
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/greg/default.nix | 34 ------------------------
 pkgs/by-name/gr/greg/package.nix         | 33 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 ---
 3 files changed, 33 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/audio/greg/default.nix
 create mode 100644 pkgs/by-name/gr/greg/package.nix

diff --git a/pkgs/applications/audio/greg/default.nix b/pkgs/applications/audio/greg/default.nix
deleted file mode 100644
index 44bd16adf092..000000000000
--- a/pkgs/applications/audio/greg/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-}:
-
-with pythonPackages;
-buildPythonApplication rec {
-  pname = "greg";
-  version = "0.4.8";
-  format = "setuptools";
-
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "manolomartinez";
-    repo = "greg";
-    tag = "v${version}";
-    sha256 = "sha256-o4+tXVJTgT52JyJOC+Glr2cvZjbTaZL8TIsmz+A4vE4=";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    feedparser
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/manolomartinez/greg";
-    description = "Command-line podcast aggregator";
-    mainProgram = "greg";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ edwtjo ];
-  };
-}
diff --git a/pkgs/by-name/gr/greg/package.nix b/pkgs/by-name/gr/greg/package.nix
new file mode 100644
index 000000000000..da9eca5d24ff
--- /dev/null
+++ b/pkgs/by-name/gr/greg/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "greg";
+  version = "0.4.8";
+  format = "setuptools";
+
+  disabled = !python3Packages.isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "manolomartinez";
+    repo = "greg";
+    tag = "v${version}";
+    hash = "sha256-o4+tXVJTgT52JyJOC+Glr2cvZjbTaZL8TIsmz+A4vE4=";
+  };
+
+  propagatedBuildInputs = [
+    python3Packages.setuptools
+    python3Packages.feedparser
+  ];
+
+  meta = {
+    homepage = "https://github.com/manolomartinez/greg";
+    description = "Command-line podcast aggregator";
+    mainProgram = "greg";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ edwtjo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 523e9b6e1320..4fe3da820ac4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2032,10 +2032,6 @@ with pkgs;
     inherit (darwin) libresolv;
   };
 
-  greg = callPackage ../applications/audio/greg {
-    pythonPackages = python3Packages;
-  };
-
   hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
