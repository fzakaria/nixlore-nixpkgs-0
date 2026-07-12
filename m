From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autobean: init at 0.2.3
Date: Sun, 12 Jul 2026 00:54:13 +0000
Message-ID: <540917.patch.9ffa676bee64@nixpkgs.nixlore.dev>
In-Reply-To: <540917@nixpkgs.nixlore.dev>
References: <540917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540917/commits/9ffa676bee6495f023d1a8760cb6624b4a7763ea
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autobean/default.nix       | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/autobean/default.nix

diff --git a/pkgs/development/python-modules/autobean/default.nix b/pkgs/development/python-modules/autobean/default.nix
new file mode 100644
index 000000000000..c3c52c411a1c
--- /dev/null
+++ b/pkgs/development/python-modules/autobean/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  beancount,
+  nix-update-script,
+  pdm-pep517,
+  pytest-cov-stub,
+  pytestCheckHook,
+  python-dateutil,
+  pyyaml,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "autobean";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SEIAROTg";
+    repo = "autobean";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JTxrDER8iSPu9Rp/7Al7KVibWOVBXdHnq6fyGVMedas=";
+  };
+
+  build-system = [
+    pdm-pep517
+  ];
+
+  dependencies = [
+    beancount
+    python-dateutil
+    pyyaml
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "autobean" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/SEIAROTg/autobean";
+    description = "Collection of plugins and scripts that help automating bookkeeping with beancount";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b11f4638909..89eb236ac48e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1597,6 +1597,8 @@ self: super: with self; {
 
   autobahn = callPackage ../development/python-modules/autobahn { };
 
+  autobean = callPackage ../development/python-modules/autobean { };
+
   autocommand = callPackage ../development/python-modules/autocommand { };
 
   autodocsumm = callPackage ../development/python-modules/autodocsumm { };
