From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins-community: init at 2.3.3
Date: Tue, 15 Sep 2026 11:40:20 +0000
Message-ID: <563555.patch.a4773ebb235a@nixpkgs.nixlore.dev>
In-Reply-To: <563555@nixpkgs.nixlore.dev>
References: <563555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563555/commits/a4773ebb235acb6a2d5fb9d36a3869c9e8812483
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildstream-plugins-community/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/buildstream-plugins-community/default.nix

diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
new file mode 100644
index 000000000000..a2bf2c765c25
--- /dev/null
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  setuptools-scm,
+  buildstream,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "buildstream-plugins-community";
+  version = "2.3.3";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "BuildStream";
+    repo = "buildstream-plugins-community";
+    tag = finalAttrs.version;
+    hash = "sha256-Fvm7TKwKmOAiVATJrvvd9I5mpPN+zkCxaMXnoksVrJE=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    buildstream
+  ];
+
+  meta = {
+    description = "BuildStream community plugins";
+    homepage = "https://gitlab.com/BuildStream/buildstream-plugins-community";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ maxmosk ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d3a3fb79ae8..417ab840218b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2760,6 +2760,10 @@ self: super: with self; {
 
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
 
+  buildstream-plugins-community =
+    callPackage ../development/python-modules/buildstream-plugins-community
+      { };
+
   bumble = callPackage ../development/python-modules/bumble { };
 
   bump-my-version = callPackage ../development/python-modules/bump-my-version { };
