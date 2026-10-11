From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.darnit-reproducibility: init at 0.1.1
Date: Sun, 11 Oct 2026 22:43:46 +0000
Message-ID: <572996.patch.521379c66dd9@nixpkgs.nixlore.dev>
In-Reply-To: <572996@nixpkgs.nixlore.dev>
References: <572996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572996/commits/521379c66dd922b0d8b318626e6eb6f79b9af83b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../darnit-reproducibility/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/darnit-reproducibility/default.nix

diff --git a/pkgs/development/python-modules/darnit-reproducibility/default.nix b/pkgs/development/python-modules/darnit-reproducibility/default.nix
new file mode 100644
index 000000000000..e2ff7a3e76ae
--- /dev/null
+++ b/pkgs/development/python-modules/darnit-reproducibility/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  darnit-core,
+  hatchling,
+  packaging,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "darnit-reproducibility";
+  inherit (darnit-core) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/packages/darnit-reproducibility";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    darnit-core
+    packaging
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "darnit_reproducibility" ];
+
+  meta = {
+    description = "Scientific reproducibility checks plugin for darnit";
+    inherit (darnit-core.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46b804f6f41c..eab7417975c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4039,6 +4039,8 @@ self: super: with self; {
 
   darnit-gittuf = callPackage ../development/python-modules/darnit-gittuf { };
 
+  darnit-reproducibility = callPackage ../development/python-modules/darnit-reproducibility { };
+
   dartsim = toPythonModule (
     pkgs.dartsim.override {
       pythonSupport = true;
