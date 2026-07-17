From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.msgfy: init at 0.2.1
Date: Fri, 17 Jul 2026 10:48:32 +0000
Message-ID: <542909.patch.a2a8151bab8d@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/a2a8151bab8d28527c81e423d1b48582a1cce9ab
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 .../python-modules/msgfy/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/msgfy/default.nix

diff --git a/pkgs/development/python-modules/msgfy/default.nix b/pkgs/development/python-modules/msgfy/default.nix
new file mode 100644
index 000000000000..4ee54fbe7705
--- /dev/null
+++ b/pkgs/development/python-modules/msgfy/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "msgfy";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "msgfy";
+    tag = "v${version}";
+    hash = "sha256-wTUq44gx4lMwL5txg6/bCWIULPEFm8B/oUxkZIFb8JE=";
+  };
+
+  build-system = [ setuptools ];
+
+  # msgfy has no runtime dependencies
+
+  pythonImportsCheck = [ "msgfy" ];
+
+  meta = {
+    description = "Python library to convert exception objects to messages";
+    homepage = "https://github.com/thombashi/msgfy";
+    changelog = "https://github.com/thombashi/msgfy/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..dadb21dc45eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11569,6 +11569,8 @@ self: super: with self; {
 
   msg-parser = callPackage ../development/python-modules/msg-parser { };
 
+  msgfy = callPackage ../development/python-modules/msgfy { };
+
   msgpack = callPackage ../development/python-modules/msgpack { };
 
   msgpack-numpy = callPackage ../development/python-modules/msgpack-numpy { };
