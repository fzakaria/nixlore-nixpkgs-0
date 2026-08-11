From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libscrc: init at 1.8.1
Date: Tue, 11 Aug 2026 15:34:18 +0000
Message-ID: <551533.patch.ffa37e1b8096@nixpkgs.nixlore.dev>
In-Reply-To: <551533@nixpkgs.nixlore.dev>
References: <551533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551533/commits/ffa37e1b8096814b3438ea0ac0ff88c78cc8121d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libscrc/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libscrc/default.nix

diff --git a/pkgs/development/python-modules/libscrc/default.nix b/pkgs/development/python-modules/libscrc/default.nix
new file mode 100644
index 000000000000..c0ecb93d150c
--- /dev/null
+++ b/pkgs/development/python-modules/libscrc/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "libscrc";
+  version = "1.8.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hex-in";
+    repo = "libscrc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SnjSermy6RCywOJ7uHe+1IfAUHPS2O/Eu4qaOWcaxLA=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "libscrc" ];
+
+  # TODO
+  #nativeCheckInputs = [ unittestCheckHook ];
+
+  meta = {
+    description = "Library for calculating CRC";
+    homepage = "https://github.com/hex-in/libscrc";
+    changelog = "https://github.com/hex-in/libscrc/blob/master/README.rst#notice";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index befd954b2254..b276f224ff94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9487,6 +9487,8 @@ self: super: with self; {
 
   libscanbuild = callPackage ../development/python-modules/libscanbuild { };
 
+  libscrc = callPackage ../development/python-modules/libscrc { };
+
   libselinux = lib.pipe pkgs.libselinux [
     toPythonModule
     (
