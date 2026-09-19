From: "Nikita Ostrenkov" <ownik.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.buildstream-plugins-community: init at 2.3.3
Date: Sat, 19 Sep 2026 13:10:23 +0000
Message-ID: <564913.patch.38893cd95877@nixpkgs.nixlore.dev>
In-Reply-To: <564913@nixpkgs.nixlore.dev>
References: <564913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564913/commits/38893cd95877e5a891a4a8f3cef037ad9d79d83f
X-GitHub-Login: ownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../buildstream-plugins-community/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/buildstream-plugins-community/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8495bc41199a..6ce7ff95e118 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22091,6 +22091,12 @@
     github = "owickstrom";
     githubId = 1464328;
   };
+  ownik = {
+    email = "ownik.dev@gmail.com";
+    name = "Nikita Ostrenkov";
+    github = "ownik";
+    githubId = 5059371;
+  };
   oxalica = {
     email = "oxalicc@pm.me";
     github = "oxalica";
diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
new file mode 100644
index 000000000000..7547ec55bbd8
--- /dev/null
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  gitUpdater,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "buildstream-plugins-community";
+  version = "2.3.3";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "BuildStream";
+    repo = "buildstream-plugins-community";
+    tag = version;
+    hash = "sha256-Fvm7TKwKmOAiVATJrvvd9I5mpPN+zkCxaMXnoksVrJE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dontCheckRuntimeDeps = true;
+
+  pythonImportsCheck = [ "buildstream_plugins_community" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    changelog = "https://gitlab.com/BuildStream/buildstream-plugins-community/-/tags/${version}";
+    description = "A community-maintained collection of BuildStream 2 plugins that don't fit in with the core plugins for whatever reason.";
+    homepage = "https://gitlab.com/BuildStream/buildstream-plugins-community";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ ownik ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27f82626d138..9e6004f8a924 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2762,6 +2762,10 @@ self: super: with self; {
 
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
 
+  buildstream-plugins-community =
+    callPackage ../development/python-modules/buildstream-plugins-community
+      { };
+
   bumble = callPackage ../development/python-modules/bumble { };
 
   bump-my-version = callPackage ../development/python-modules/bump-my-version { };
