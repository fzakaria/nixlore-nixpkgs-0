From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cryptop: move to by-name
Date: Tue, 05 Aug 2025 04:11:11 +0000
Message-ID: <431084.patch.047f027ad7e1@nixpkgs.nixlore.dev>
In-Reply-To: <431084@nixpkgs.nixlore.dev>
References: <431084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431084/commits/047f027ad7e1a658f0cf2bff1e1373a6422d4c22
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/cryptop/default.nix           | 32 -------------------
 pkgs/by-name/cr/cryptop/package.nix           | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/cryptop/default.nix
 create mode 100644 pkgs/by-name/cr/cryptop/package.nix

diff --git a/pkgs/applications/blockchains/cryptop/default.nix b/pkgs/applications/blockchains/cryptop/default.nix
deleted file mode 100644
index 07430c794792..000000000000
--- a/pkgs/applications/blockchains/cryptop/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "cryptop";
-  version = "0.2.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0akrrz735vjfrm78plwyg84vabj0x3qficq9xxmy9kr40fhdkzpb";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    setuptools
-    requests
-    requests-cache
-  ];
-
-  # No tests in archive
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/huwwp/cryptop";
-    description = "Command line Cryptocurrency Portfolio";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bhipple ];
-    mainProgram = "cryptop";
-  };
-}
diff --git a/pkgs/by-name/cr/cryptop/package.nix b/pkgs/by-name/cr/cryptop/package.nix
new file mode 100644
index 000000000000..07430c794792
--- /dev/null
+++ b/pkgs/by-name/cr/cryptop/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "cryptop";
+  version = "0.2.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0akrrz735vjfrm78plwyg84vabj0x3qficq9xxmy9kr40fhdkzpb";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools
+    requests
+    requests-cache
+  ];
+
+  # No tests in archive
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/huwwp/cryptop";
+    description = "Command line Cryptocurrency Portfolio";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bhipple ];
+    mainProgram = "cryptop";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6611e9b75612..244767fc50e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14237,8 +14237,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  cryptop = callPackage ../applications/blockchains/cryptop { };
-
   elements = libsForQt5.callPackage ../applications/blockchains/elements {
     withGui = true;
     inherit (darwin) autoSignDarwinBinariesHook;
