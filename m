From: "pengo" <pengo@pengo.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.foundrytools-cli: init at 2.1.1
Date: Thu, 10 Sep 2026 03:52:42 +0000
Message-ID: <561803.patch.9dfceec03c85@nixpkgs.nixlore.dev>
In-Reply-To: <561803@nixpkgs.nixlore.dev>
References: <561803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561803/commits/9dfceec03c85befda35d5af8f157e021f896318b
X-GitHub-Login: pengolord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../foundrytools-cli/default.nix              | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/foundrytools-cli/default.nix

diff --git a/pkgs/development/python-modules/foundrytools-cli/default.nix b/pkgs/development/python-modules/foundrytools-cli/default.nix
new file mode 100644
index 000000000000..d60ae4579546
--- /dev/null
+++ b/pkgs/development/python-modules/foundrytools-cli/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  afdko,
+  click,
+  foundrytools,
+  loguru,
+  pathvalidate,
+  rich,
+  ufolib2,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "foundrytools-cli";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ftCLI";
+    repo = "FoundryTools-CLI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KYCiFs5IJwE+OGxQ+UcOSzjd3noeO21OVXtPpsyLfFU=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    afdko
+    click
+    foundrytools
+    loguru
+    pathvalidate
+    rich
+    ufolib2
+  ];
+
+  meta = {
+    description = "Command line interface for the FoundryTools library";
+    homepage = "https://github.com/ftCLI/FoundryTools-CLI";
+    changelog = "https://github.com/ftCLI/FoundryTools-CLI/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pengo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a7c54cd3e5..844922d69c27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6452,6 +6452,8 @@ self: super: with self; {
 
   foundrytools = callPackage ../development/python-modules/foundrytools { };
 
+  foundrytools-cli = callPackage ../development/python-modules/foundrytools-cli { };
+
   fountains = callPackage ../development/python-modules/fountains { };
 
   foxdot = callPackage ../development/python-modules/foxdot { };
