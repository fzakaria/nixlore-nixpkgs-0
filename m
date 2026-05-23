From: "alik" <asunnetcoglu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.sty: init at 1.0.6
Date: Sat, 23 May 2026 09:55:44 +0000
Message-ID: <523294.patch.0040618e37aa@nixpkgs.nixlore.dev>
In-Reply-To: <523294@nixpkgs.nixlore.dev>
References: <523294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523294/commits/0040618e37aa79c1cde418bcd1acc60f6f4b9ac5
X-GitHub-Login: alikaansun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sty/default.nix            | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/sty/default.nix

diff --git a/pkgs/development/python-modules/sty/default.nix b/pkgs/development/python-modules/sty/default.nix
new file mode 100644
index 000000000000..cde5c0ee1f87
--- /dev/null
+++ b/pkgs/development/python-modules/sty/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sty";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-1D7Lcbe60LVtYiyyGdC+MDwW/LQUO4TRRl3tIuKbqgA=";
+  };
+
+  nativeBuildInputs = [ poetry-core ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "String styling for your terminal";
+    homepage = "https://github.com/feluxe/sty";
+    license = licenses.mit;
+    maintainers = with maintainers; [ alikaansun ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 478243941647..3d6d24c2dc04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19797,6 +19797,8 @@ self: super: with self; {
 
   stups-zign = callPackage ../development/python-modules/stups-zign { };
 
+  sty = callPackage ../development/python-modules/sty { };
+
   stytra = callPackage ../development/python-modules/stytra { };
 
   subarulink = callPackage ../development/python-modules/subarulink { };
