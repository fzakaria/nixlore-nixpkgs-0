From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.multiarchive: init at 0.1.4.post1
Date: Wed, 09 Sep 2026 09:18:32 +0000
Message-ID: <561542.patch.d6ef787a1354@nixpkgs.nixlore.dev>
In-Reply-To: <561542@nixpkgs.nixlore.dev>
References: <561542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561542/commits/d6ef787a13545542ba9c9add7ac9559d11cb5655
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/multiarchive/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/multiarchive/default.nix

diff --git a/pkgs/development/python-modules/multiarchive/default.nix b/pkgs/development/python-modules/multiarchive/default.nix
new file mode 100644
index 000000000000..75610a44843f
--- /dev/null
+++ b/pkgs/development/python-modules/multiarchive/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # tests
+  pytestCheckHook,
+  rarfile,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "multiarchive";
+  version = "0.1.4.post1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NSPC911";
+    repo = "multiarchive";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7YOcB0z3ZzYATPAbBZIHOvLDrc/Dl2K9TBQtaG9+58o=";
+  };
+
+  #TODO: target uv_build>=0.12.0 when https://github.com/NixOS/nixpkgs/pull/554025
+  # ([python-updates] major updates 2026-08-18) reaches master
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.12.0,<0.13.0' 'uv_build'
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    rarfile
+  ];
+
+  pythonImportsCheck = [ "multiarchive" ];
+
+  meta = {
+    changelog = "https://github.com/NSPC911/multiarchive/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/NSPC911/multiarchive";
+    description = "Unified interface for reading multiple archive formats";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kangazero ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a7c54cd3e5..060410ed83ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11297,6 +11297,8 @@ self: super: with self; {
 
   multiaddr = callPackage ../development/python-modules/multiaddr { };
 
+  multiarchive = callPackage ../development/python-modules/multiarchive { };
+
   multidict = callPackage ../development/python-modules/multidict { };
 
   multimethod = callPackage ../development/python-modules/multimethod { };
