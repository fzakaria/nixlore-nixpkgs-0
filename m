From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.setuptools-git-versioning: add setupHook
Date: Sat, 25 Oct 2025 03:18:03 +0000
Message-ID: <455432.patch.09d235bd959f@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432/commits/09d235bd959fe5e8f1afbef93d5c7258b061aa3d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/setuptools-git-versioning/default.nix    | 2 ++
 .../python-modules/setuptools-git-versioning/setup-hook.sh  | 6 ++++++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/development/python-modules/setuptools-git-versioning/setup-hook.sh

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index abadfc304d10..873ec69474a8 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -54,6 +54,8 @@ buildPythonPackage (finalAttrs: {
     tomli-w
   ];
 
+  setupHook = ./setup-hook.sh;
+
   disabledTests = [
     # runs an isolated build that uses internet to download dependencies
     "test_config_not_used"
diff --git a/pkgs/development/python-modules/setuptools-git-versioning/setup-hook.sh b/pkgs/development/python-modules/setuptools-git-versioning/setup-hook.sh
new file mode 100644
index 000000000000..82c27dfdb4ae
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-git-versioning/setup-hook.sh
@@ -0,0 +1,6 @@
+setSetuptoolsGitVersioningBypassFile() {
+  echo "Executing setSetuptoolsGitVersioningBypassFile"
+  echo "Version: $version" >> PKG-INFO
+}
+
+prePatchHooks+=(setSetuptoolsGitVersioningBypassFile)
