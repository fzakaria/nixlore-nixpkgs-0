From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.cron-converter: init at 1.2.2
Date: Thu, 18 Sep 2025 11:36:13 +0000
Message-ID: <444005.patch.01174307fc0c@nixpkgs.nixlore.dev>
In-Reply-To: <444005@nixpkgs.nixlore.dev>
References: <444005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444005/commits/01174307fc0c228ce2624e70ebcb8bef4b3a5369
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cron-converter/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/cron-converter/default.nix

diff --git a/pkgs/development/python-modules/cron-converter/default.nix b/pkgs/development/python-modules/cron-converter/default.nix
new file mode 100644
index 000000000000..e6c6f9afe1f0
--- /dev/null
+++ b/pkgs/development/python-modules/cron-converter/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  unittestCheckHook,
+  setuptools,
+  python-dateutil,
+  python,
+}:
+buildPythonPackage rec {
+  pname = "cron-converter";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Sonic0";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-XpkpEMurRrhq1S4XnhPRW5CCBk+HzljOSQfZ98VJ7UE=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [ python-dateutil ];
+
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s tests/unit -v
+    ${python.interpreter} -m unittest discover -s tests/integration -v
+  '';
+
+  pythonImportsCheck = [ "cron_converter" ];
+
+  meta = with lib; {
+    description = "Cron string parser and iteration for the datetime object with a cron like format";
+    homepage = "https://github.com/Sonic0/cron-converter";
+    changelog = "https://github.com/Sonic0/cron-converter/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ b4dm4n ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8cd299ecab21..4cb54238d4c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3120,6 +3120,8 @@ self: super: with self; {
     }
   );
 
+  cron-converter = callPackage ../development/python-modules/cron-converter { };
+
   cron-descriptor = callPackage ../development/python-modules/cron-descriptor { };
 
   croniter = callPackage ../development/python-modules/croniter { };
