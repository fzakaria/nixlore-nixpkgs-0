From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.slskd-api: init at 0.2.4
Date: Mon, 25 May 2026 21:08:36 +0000
Message-ID: <524201.patch.937c1fe708cb@nixpkgs.nixlore.dev>
In-Reply-To: <524201@nixpkgs.nixlore.dev>
References: <524201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524201/commits/937c1fe708cb70cf09be833adaa794391c4bc48e
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Hugo Renard <hugo.renard@protonmail.com>
---
 .../python-modules/slskd-api/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/slskd-api/default.nix

diff --git a/pkgs/development/python-modules/slskd-api/default.nix b/pkgs/development/python-modules/slskd-api/default.nix
new file mode 100644
index 000000000000..4d45bef3b281
--- /dev/null
+++ b/pkgs/development/python-modules/slskd-api/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools-git-versioning,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slskd-api";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bigoulours";
+    repo = "slskd-python-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rEfBT13NutwCfrWcxQf67rhtmxlB8Ws6RY8fObidSs8=";
+  };
+
+  nativeBuildInputs = [ setuptools-git-versioning ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "slskd_api" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "API Wrapper to interact with slskd";
+    homepage = "https://slskd-api.readthedocs.io/";
+    changelog = "https://github.com/bigoulours/slskd-python-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ hougo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 712c6adb33b0..960825b4b07f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18130,6 +18130,8 @@ self: super: with self; {
 
   slpp = callPackage ../development/python-modules/slpp { };
 
+  slskd-api = callPackage ../development/python-modules/slskd-api { };
+
   slugid = callPackage ../development/python-modules/slugid { };
 
   sly = callPackage ../development/python-modules/sly { };
