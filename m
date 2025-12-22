From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python313Packages.diskcache-stubs: init at 5.6.3.6
Date: Mon, 22 Dec 2025 19:31:08 +0000
Message-ID: <473396.patch.07d9127c3c45@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/07d9127c3c451ef49d87720130e6d3b6002975b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diskcache stubs

https://github.com/phi-friday/diskcache-stubs
---
 .../diskcache-stubs/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/diskcache-stubs/default.nix

diff --git a/pkgs/development/python-modules/diskcache-stubs/default.nix b/pkgs/development/python-modules/diskcache-stubs/default.nix
new file mode 100644
index 000000000000..c4d07ea702e1
--- /dev/null
+++ b/pkgs/development/python-modules/diskcache-stubs/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "diskcache-stubs";
+  version = "5.6.3.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "phi-friday";
+    repo = "diskcache-stubs";
+    tag = "v${version}";
+    hash = "sha256-yYds/00K9XyJirreBGG/r30HZTyBQbFa6N4EizsmdKg=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ typing-extensions ];
+
+  pythonImportsCheck = [ "diskcache-stubs" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Diskcache stubs";
+    homepage = "https://github.com/phi-friday/diskcache-stubs";
+    changelog = "https://github.com/phi-friday/diskcache-stubs/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa3fbf20a8f3..6ce0749780a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3869,6 +3869,8 @@ self: super: with self; {
 
   diskcache = callPackage ../development/python-modules/diskcache { };
 
+  diskcache-stubs = callPackage ../development/python-modules/diskcache-stubs { };
+
   disnake = callPackage ../development/python-modules/disnake { };
 
   disposable-email-domains = callPackage ../development/python-modules/disposable-email-domains { };
