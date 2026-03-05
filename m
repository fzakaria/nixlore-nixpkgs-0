From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.obsidian-callouts: init at 1.0.1
Date: Thu, 05 Mar 2026 15:32:45 +0000
Message-ID: <496915.patch.f7dd55aac5c7@nixpkgs.nixlore.dev>
In-Reply-To: <496915@nixpkgs.nixlore.dev>
References: <496915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496915/commits/f7dd55aac5c7bb3c227abcbbc9ae482d6ccbde92
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obsidian-callouts/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/obsidian-callouts/default.nix

diff --git a/pkgs/development/python-modules/obsidian-callouts/default.nix b/pkgs/development/python-modules/obsidian-callouts/default.nix
new file mode 100644
index 000000000000..8010eb3d6772
--- /dev/null
+++ b/pkgs/development/python-modules/obsidian-callouts/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  markdown,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "obsidian-callouts";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GooRoo";
+    repo = "obsidian-callouts";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-inq/c5rJ8YirwfFrlfhFVe9FqOt/o2Nkv7+EFUoYBXA=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    markdown
+  ];
+
+  pythonImportsCheck = [
+    "obsidian_callouts"
+  ];
+
+  # No tests are available
+  doCheck = false;
+
+  meta = {
+    description = "A plugin for Python-Markdown that allows you to use callouts as in Obsidian";
+    homepage = "https://github.com/GooRoo/obsidian-callouts";
+    license = with lib.licenses; [
+      bsd3
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "obsidian-callouts";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8cc43456a6b..1d3e36ee7137 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11265,6 +11265,8 @@ self: super: with self; {
 
   objsize = callPackage ../development/python-modules/objsize { };
 
+  obsidian-callouts = callPackage ../development/python-modules/obsidian-callouts { };
+
   obspy = callPackage ../development/python-modules/obspy { };
 
   oca-port = callPackage ../development/python-modules/oca-port { };
