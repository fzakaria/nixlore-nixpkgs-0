From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.darnit-gittuf: init at 0.1.1
Date: Sun, 11 Oct 2026 22:43:45 +0000
Message-ID: <572996.patch.bdfdbb5c1aa4@nixpkgs.nixlore.dev>
In-Reply-To: <572996@nixpkgs.nixlore.dev>
References: <572996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572996/commits/bdfdbb5c1aa460005f315921fbb357f281daeb27
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/darnit-gittuf/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/darnit-gittuf/default.nix

diff --git a/pkgs/development/python-modules/darnit-gittuf/default.nix b/pkgs/development/python-modules/darnit-gittuf/default.nix
new file mode 100644
index 000000000000..cd7d0a81b776
--- /dev/null
+++ b/pkgs/development/python-modules/darnit-gittuf/default.nix
@@ -0,0 +1,31 @@
+{
+  buildPythonPackage,
+  darnit-core,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "darnit-gittuf";
+  inherit (darnit-core) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/packages/darnit-gittuf";
+
+  build-system = [ hatchling ];
+
+  dependencies = [ darnit-core ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "darnit_gittuf" ];
+
+  meta = {
+    description = "Gittuf policy checks plugin for darnit";
+    inherit (darnit-core.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae568f6d1bf0..46b804f6f41c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4037,6 +4037,8 @@ self: super: with self; {
 
   darnit-core = callPackage ../development/python-modules/darnit-core { };
 
+  darnit-gittuf = callPackage ../development/python-modules/darnit-gittuf { };
+
   dartsim = toPythonModule (
     pkgs.dartsim.override {
       pythonSupport = true;
