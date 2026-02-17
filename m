From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] python3Packages.pyboxen: init at 1.3.0
Date: Tue, 17 Feb 2026 11:57:14 +0000
Message-ID: <491371.patch.40c8e5601311@nixpkgs.nixlore.dev>
In-Reply-To: <491371@nixpkgs.nixlore.dev>
References: <491371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491371/commits/40c8e56013113b23e987c75b8fa86da8ca006fce
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyboxen/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyboxen/default.nix

diff --git a/pkgs/development/python-modules/pyboxen/default.nix b/pkgs/development/python-modules/pyboxen/default.nix
new file mode 100644
index 000000000000..8c009fbf1f7e
--- /dev/null
+++ b/pkgs/development/python-modules/pyboxen/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  poetry-core,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "pyboxen";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "savioxavier";
+    repo = "pyboxen";
+    tag = "v${version}";
+    hash = "sha256-ck6/BocsL0Up3G561n1JmWp0Hh1wnRfA8mXFOgYpA7c=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    rich
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Incredibly customizable terminal boxes for Python";
+    homepage = "https://github.com/savioxavier/pyboxen";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mrtipson ];
+    changelog = "https://github.com/savioxavier/pyboxen/releases/tag/${src.tag}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfa26f8b388b..c9485715f3cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13178,6 +13178,8 @@ self: super: with self; {
 
   pybox2d = callPackage ../development/python-modules/pybox2d { };
 
+  pyboxen = callPackage ../development/python-modules/pyboxen { };
+
   pybravia = callPackage ../development/python-modules/pybravia { };
 
   pybrowserid = callPackage ../development/python-modules/pybrowserid { };
