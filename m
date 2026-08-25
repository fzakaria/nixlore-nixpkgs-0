From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.stcrestclient: init at 1.9.8
Date: Tue, 25 Aug 2026 12:54:41 +0000
Message-ID: <556393.patch.299327387b11@nixpkgs.nixlore.dev>
In-Reply-To: <556393@nixpkgs.nixlore.dev>
References: <556393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556393/commits/299327387b1109fb8c92eecf6cbde6bf1493f504
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stcrestclient/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/stcrestclient/default.nix

diff --git a/pkgs/development/python-modules/stcrestclient/default.nix b/pkgs/development/python-modules/stcrestclient/default.nix
new file mode 100644
index 000000000000..cd0c9a4a6828
--- /dev/null
+++ b/pkgs/development/python-modules/stcrestclient/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "stcrestclient";
+  version = "1.9.8";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Viavi-TestCenter";
+    repo = "py-stcrestclient";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fQ3TF/ub5gGZetdUrKTA2HbrxM7HO/05ZlJKhbq1Qbc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "stcrestclient" ];
+
+  meta = {
+    changelog = "https://github.com/Viavi-TestCenter/py-stcrestclient/releases/tag/${finalAttrs.src.tag}";
+    description = "Client modules for the Spirent TestCenter (STC) ReST API";
+    homepage = "https://github.com/Viavi-TestCenter/py-stcrestclient";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f1e98da4130..6428544c7d4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19929,6 +19929,8 @@ self: super: with self; {
 
   statsmodels = callPackage ../development/python-modules/statsmodels { };
 
+  stcrestclient = callPackage ../development/python-modules/stcrestclient { };
+
   std-uritemplate = callPackage ../development/python-modules/std-uritemplate { };
 
   std2 = callPackage ../development/python-modules/std2 { };
