From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greenstalk: init at 2.1.1
Date: Mon, 03 Aug 2026 12:31:34 +0000
Message-ID: <548806.patch.c1f203471795@nixpkgs.nixlore.dev>
In-Reply-To: <548806@nixpkgs.nixlore.dev>
References: <548806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548806/commits/c1f203471795765718eb5eda77b986923c1ba0a2
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/greenstalk/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/greenstalk/default.nix

diff --git a/pkgs/development/python-modules/greenstalk/default.nix b/pkgs/development/python-modules/greenstalk/default.nix
new file mode 100644
index 000000000000..805cb7c4e378
--- /dev/null
+++ b/pkgs/development/python-modules/greenstalk/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "greenstalk";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-6Jt2lN2rvWlWK/4RFA/awa/J/ty+Lt9kZOr3w1VTPvg=";
+  };
+
+  build-system = [ hatchling ];
+
+  doCheck = false;
+
+  dependencies = [
+  ];
+
+  meta = {
+    description = "A Python client for the beanstalkd work queue";
+    homepage = "https://github.com/justinmayhew/greenstalk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jbcrail ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d70e57ff7a9e..fb8f3c4cb901 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7173,6 +7173,8 @@ self: super: with self; {
 
   greenplanet-energy-api = callPackage ../development/python-modules/greenplanet-energy-api { };
 
+  greenstalk = callPackage ../development/python-modules/greenstalk { };
+
   gremlinpython = callPackage ../development/python-modules/gremlinpython { };
 
   grep-ast = callPackage ../development/python-modules/grep-ast { };
