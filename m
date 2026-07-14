From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.thumbhash: init at 0.1.2
Date: Tue, 14 Jul 2026 17:27:43 +0000
Message-ID: <541886.patch.eb8f542e60c3@nixpkgs.nixlore.dev>
In-Reply-To: <541886@nixpkgs.nixlore.dev>
References: <541886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541886/commits/eb8f542e60c3af512b3d3568f208657c92c3eebc
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/thumbhash/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/thumbhash/default.nix

diff --git a/pkgs/development/python-modules/thumbhash/default.nix b/pkgs/development/python-modules/thumbhash/default.nix
new file mode 100644
index 000000000000..357bc4f5a446
--- /dev/null
+++ b/pkgs/development/python-modules/thumbhash/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  hatchling,
+  pillow,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "thumbhash";
+  version = "0.1.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # the pyproject.toml of GitHub release "v0.1.2" uses "thumbhash-py"
+  # for the project name and does not build.
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-705jmPk/O1rUgNyOOjs6IAgTyGqIV/sGn4R4voCfgkc=";
+  };
+
+  build-system = [ hatchling ];
+
+  optional-dependencies = [ pillow ];
+
+  meta = {
+    description = "Python port of thumbhash, a representation of an image placeholder";
+    homepage = "https://github.com/justinforlenza/thumbhash-py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ haansn08 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ccb3285fe6d..610a2f84c30a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20230,6 +20230,8 @@ self: super: with self; {
 
   thttp = callPackage ../development/python-modules/thttp { };
 
+  thumbhash = callPackage ../development/python-modules/thumbhash { };
+
   tianshou = callPackage ../development/python-modules/tianshou { };
 
   tidalapi = callPackage ../development/python-modules/tidalapi { };
