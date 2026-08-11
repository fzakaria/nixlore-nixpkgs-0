From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pysctp: init at 0.7.3
Date: Tue, 11 Aug 2026 19:05:21 +0000
Message-ID: <551581.patch.d84c7ac23c4d@nixpkgs.nixlore.dev>
In-Reply-To: <551581@nixpkgs.nixlore.dev>
References: <551581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551581/commits/d84c7ac23c4d0b77e31548af5ee2c98fc2681d5b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysctp/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysctp/default.nix

diff --git a/pkgs/development/python-modules/pysctp/default.nix b/pkgs/development/python-modules/pysctp/default.nix
new file mode 100644
index 000000000000..061dfca0202d
--- /dev/null
+++ b/pkgs/development/python-modules/pysctp/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lksctp-tools,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pysctp";
+  version = "0.7.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "P1sec";
+    repo = "pysctp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CtWS+tuh2+Q9Hr64W6bsPE2v020BpnUJ5FDHblGCcYs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ lksctp-tools ];
+
+  pythonImportsCheck = [ "sctp" ];
+
+  # running the tests fails with OSError: [Errno 93] Protocol not supported
+  doCheck = false;
+
+  meta = {
+    description = "SCTP stack for Python";
+    homepage = "https://github.com/P1sec/pysctp";
+    changelog = "https://github.com/pycrate-org/pycrate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c410ac2e421..3856949d48ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15837,6 +15837,8 @@ self: super: with self; {
 
   pyscss = callPackage ../development/python-modules/pyscss { };
 
+  pysctp = callPackage ../development/python-modules/pysctp { };
+
   pysdcp = callPackage ../development/python-modules/pysdcp { };
 
   pysdl2 = callPackage ../development/python-modules/pysdl2 { };
