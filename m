From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.shinycat: init at 0.2.8
Date: Sat, 11 Oct 2025 17:57:51 +0000
Message-ID: <451078.patch.9339e431fa70@nixpkgs.nixlore.dev>
In-Reply-To: <451078@nixpkgs.nixlore.dev>
References: <451078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451078/commits/9339e431fa702fbbff54a7c8288306fe3522cad3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shinychat/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/shinychat/default.nix

diff --git a/pkgs/development/python-modules/shinychat/default.nix b/pkgs/development/python-modules/shinychat/default.nix
new file mode 100644
index 000000000000..550d8b086c5f
--- /dev/null
+++ b/pkgs/development/python-modules/shinychat/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  htmltools,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "shinychat";
+  version = "0.2.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "posit-dev";
+    repo = "shinychat";
+    tag = "py/v${version}";
+    hash = "sha256-thdLaZ+rnD8yumxhjXOLhufcSBD0oNKOWSxxDdJ9tNU=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    htmltools
+  ];
+
+  pythonRemoveDeps = [ "shiny" ];
+
+  pythonImportsCheck = [ "shinychat" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Chat UI component for Shiny for Python";
+    homepage = "https://posit-dev.github.io/shinychat";
+    changelog = "https://github.com/posit-dev/shinychat/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f5db002b880..3516b9117786 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16750,6 +16750,8 @@ self: super: with self; {
 
   shiny = callPackage ../development/python-modules/shiny { };
 
+  shinychat = callPackage ../development/python-modules/shinychat { };
+
   shippinglabel = callPackage ../development/python-modules/shippinglabel { };
 
   shiv = callPackage ../development/python-modules/shiv { };
