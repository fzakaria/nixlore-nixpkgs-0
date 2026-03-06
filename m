From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore-cli: init at 1.4.1
Date: Fri, 06 Mar 2026 14:12:51 +0000
Message-ID: <497236.patch.d36928dd2947@nixpkgs.nixlore.dev>
In-Reply-To: <497236@nixpkgs.nixlore.dev>
References: <497236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497236/commits/d36928dd29473a2cf76f5ebdb2ba94573e1bdd9b
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshcore-cli/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshcore-cli/default.nix

diff --git a/pkgs/development/python-modules/meshcore-cli/default.nix b/pkgs/development/python-modules/meshcore-cli/default.nix
new file mode 100644
index 000000000000..00797fe5aa82
--- /dev/null
+++ b/pkgs/development/python-modules/meshcore-cli/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  # dependencies
+  bleak,
+  prompt-toolkit,
+  pycryptodome,
+  requests,
+  meshcore,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "meshcore-cli";
+  version = "1.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meshcore-dev";
+    repo = "meshcore-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z8k8m6exl5+Fiz7QncN/isG3cQZt17Vb/ruXzPZAMoo=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    bleak
+    prompt-toolkit
+    pycryptodome
+    requests
+    meshcore
+  ];
+
+  pythonImportsCheck = [ "meshcore_cli" ];
+
+  meta = {
+    description = "Command line interface to meshcore companion radios and repeaters";
+    homepage = "https://github.com/meshcore-dev/meshcore-cli";
+    changelog = "https://github.com/meshcore-dev/meshcore-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "meshcore-cli";
+    maintainers = with lib.maintainers; [ robertjakub ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 097e84c7d506..cc404dad033c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9690,6 +9690,8 @@ self: super: with self; {
 
   meshcore = callPackage ../development/python-modules/meshcore { };
 
+  meshcore-cli = callPackage ../development/python-modules/meshcore-cli { };
+
   meshio = callPackage ../development/python-modules/meshio { };
 
   meshlabxml = callPackage ../development/python-modules/meshlabxml { };
