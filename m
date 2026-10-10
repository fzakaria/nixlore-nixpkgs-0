From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildstream-plugins-community: init at 2.3.3
Date: Sat, 10 Oct 2026 18:08:50 +0000
Message-ID: <572565.patch.f806f7d35003@nixpkgs.nixlore.dev>
In-Reply-To: <572565@nixpkgs.nixlore.dev>
References: <572565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572565/commits/f806f7d35003f928b0eabe99696ce3ad211ead81
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several plugin submodules (cargo2, git, deb, httpfetcher, pypi) import
dulwich, tomlkit, arpy, requests, or packaging unconditionally, but
these were only declared as extras upstream, not as hard dependencies.
Add them as unconditional dependencies so the plugins are importable
out of the box.

`buildstream-plugins-community` is loaded by `bst` at runtime via
pluginbase, so it always has `buildstream` present in its environment
when imported; drop it from the wheel's declared dependencies instead
of propagating it as a `dependencies` entry, to avoid pulling a second
`buildstream` closure into consumers that already bundle it.

Assisted-by: Claude <noreply@anthropic.com>
(cherry picked from commit bb1281cd4bb6c86680079e432881c9ffe22223ab)
---
 .../buildstream-plugins-community/default.nix | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/buildstream-plugins-community/default.nix

diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
new file mode 100644
index 000000000000..ea6559fa06ca
--- /dev/null
+++ b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  gitUpdater,
+  setuptools,
+  setuptools-scm,
+  # Optional plugin dependencies, matching upstream's pyproject.toml extras.
+  arpy,
+  dulwich,
+  packaging,
+  requests,
+  tomlkit,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "buildstream-plugins-community";
+  version = "2.3.3";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "buildstream";
+    repo = "buildstream-plugins-community";
+    tag = finalAttrs.version;
+    hash = "sha256-Fvm7TKwKmOAiVATJrvvd9I5mpPN+zkCxaMXnoksVrJE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    arpy
+    dulwich
+    packaging
+    requests
+    tomlkit
+  ];
+
+  # Loaded by `bst` at runtime via pluginbase, so `buildstream` is always
+  # present when imported; drop it here instead of propagating a second
+  # `buildstream` closure into consumers that already bundle one.
+  pythonRemoveDeps = [ "buildstream" ];
+
+  pythonImportsCheck = [ "buildstream_plugins_community" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    changelog = "https://gitlab.com/BuildStream/buildstream-plugins-community/-/blob/${finalAttrs.src.tag}/NEWS";
+    description = "BuildStream community plugins";
+    homepage = "https://gitlab.com/buildstream/buildstream-plugins-community";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ shymega ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f77369f58b37..3f86180ab880 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2393,6 +2393,10 @@ self: super: with self; {
 
   buildstream-plugins = callPackage ../development/python-modules/buildstream-plugins { };
 
+  buildstream-plugins-community =
+    callPackage ../development/python-modules/buildstream-plugins-community
+      { };
+
   bumble = callPackage ../development/python-modules/bumble { };
 
   bump-my-version = callPackage ../development/python-modules/bump-my-version { };
