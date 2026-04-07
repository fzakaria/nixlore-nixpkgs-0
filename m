From: "Twig" <git@beaver.mom>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.davey: init at 0.1.5
Date: Tue, 07 Apr 2026 16:17:07 +0000
Message-ID: <507646.patch.f9b0d04df6b9@nixpkgs.nixlore.dev>
In-Reply-To: <507646@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646/commits/f9b0d04df6b95a8fc885f1b11951bb03288f0598
X-GitHub-Login: JustTemmie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is required in order to support voice within python3Packages.discord.py >= 2.7.0
---
 .../python-modules/davey/default.nix          | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/davey/default.nix

diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
new file mode 100644
index 000000000000..392d562320f8
--- /dev/null
+++ b/pkgs/development/python-modules/davey/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  maturin,
+}:
+
+buildPythonPackage rec {
+  pname = "davey";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "Snazzah";
+    repo = "davey";
+    tag = "py-${version}";
+    hash = "sha256-WR8OBYZXNxFfToVn0ZNkacZPN04w/y3tCK6/xCP50gI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-kLLOuwGCfkByXt6LW8vGxS1JYQW+r/tW7dOiKx6M4k4=";
+  };
+
+  nativeBuildInputs = [
+    maturin
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  format = "pyproject";
+
+  maturinBuildFlags = [
+    "--manifest-path"
+    "davey-python/Cargo.toml"
+  ];
+
+  pythonImportsCheck = [ "davey" ];
+
+  meta = {
+    description = "A Discord Audio & Video End-to-End Encryption (DAVE) Protocol Rust implementation";
+    homepage = "https://github.com/Snazzah/davey";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ twig ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e5c7e5fc7a5b..b50fb2a0510f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3654,6 +3654,8 @@ self: super: with self; {
 
   datrie = callPackage ../development/python-modules/datrie { };
 
+  davey = callPackage ../development/python-modules/davey { };
+
   dawg-python = callPackage ../development/python-modules/dawg-python { };
 
   dawg2-python = callPackage ../development/python-modules/dawg2-python { };
