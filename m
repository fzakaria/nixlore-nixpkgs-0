From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pythonkuma: init at 0.3.1
Date: Sat, 09 Aug 2025 22:49:42 +0000
Message-ID: <432378.patch.2cb2aaaf22c1@nixpkgs.nixlore.dev>
In-Reply-To: <432378@nixpkgs.nixlore.dev>
References: <432378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432378/commits/2cb2aaaf22c1f2148b6555693e4aae79d07750d5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythonkuma/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythonkuma/default.nix

diff --git a/pkgs/development/python-modules/pythonkuma/default.nix b/pkgs/development/python-modules/pythonkuma/default.nix
new file mode 100644
index 000000000000..a7db14f2c312
--- /dev/null
+++ b/pkgs/development/python-modules/pythonkuma/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-regex-commit,
+  hatchling,
+  mashumaro,
+  prometheus-client,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pythonkuma";
+  version = "0.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "tr4nt0r";
+    repo = "pythonkuma";
+    tag = "v${version}";
+    hash = "sha256-1coD4bDLMWQLvN3zt/++hmut0DLdg7aAKz5HtDhomso=";
+  };
+
+  build-system = [
+    hatch-regex-commit
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+    prometheus-client
+  ];
+
+  # Tests are minimal and don't test functionality
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pythonkuma"
+  ];
+
+  meta = {
+    description = "Simple Python wrapper for Uptime Kuma";
+    homepage = "https://github.com/tr4nt0r/pythonkuma";
+    changelog = "https://github.com/tr4nt0r/pythonkuma/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4870605e1404..975137c391b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14928,6 +14928,8 @@ self: super: with self; {
     meson = pkgs.meson.override { python3 = self.python; };
   };
 
+  pythonkuma = callPackage ../development/python-modules/pythonkuma { };
+
   pythonnet = callPackage ../development/python-modules/pythonnet { };
 
   pythonocc-core = toPythonModule (
