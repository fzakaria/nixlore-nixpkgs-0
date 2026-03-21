From: "Daniel Cooper" <stacksparrow4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cprint: init at 1.2.2
Date: Sat, 21 Mar 2026 21:38:37 +0000
Message-ID: <502043.patch.2db22272b7b7@nixpkgs.nixlore.dev>
In-Reply-To: <502043@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043/commits/2db22272b7b7037748a91e22708306cfe1b9c4bb
X-GitHub-Login: stacksparrow4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cprint/default.nix         | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/cprint/default.nix

diff --git a/pkgs/development/python-modules/cprint/default.nix b/pkgs/development/python-modules/cprint/default.nix
new file mode 100644
index 000000000000..7c38df0bd6a9
--- /dev/null
+++ b/pkgs/development/python-modules/cprint/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage {
+  pname = "cprint";
+  version = "1.2.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "EVasseure";
+    repo = "cprint";
+    rev = "cae3fdce19c82608b426a6371c057f7d1c39ea6f";
+    hash = "sha256-JimZFYLeXCkGNkNijSTPEyjTkV+W4supe7RVEzKNsuk=";
+  };
+
+  pythonImportsCheck = [ "cprint" ];
+
+  meta = {
+    description = "Printing and debugging with color";
+    homepage = "https://github.com/EVasseure/cprint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stacksparrow4 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0511b587c132..60c176aa56ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3262,6 +3262,8 @@ self: super: with self; {
 
   cppy = callPackage ../development/python-modules/cppy { };
 
+  cprint = callPackage ../development/python-modules/cprint { };
+
   cpufeature = callPackage ../development/python-modules/cpufeature { };
 
   cpyparsing = callPackage ../development/python-modules/cpyparsing { };
