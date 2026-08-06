From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pin-pink: init at 4.3.0
Date: Thu, 06 Aug 2026 13:23:43 +0000
Message-ID: <549876.patch.d971fc6be4a6@nixpkgs.nixlore.dev>
In-Reply-To: <549876@nixpkgs.nixlore.dev>
References: <549876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549876/commits/d971fc6be4a62651a3a8d690efaee78b1e2e4f78
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pin-pink/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/pin-pink/default.nix

diff --git a/pkgs/development/python-modules/pin-pink/default.nix b/pkgs/development/python-modules/pin-pink/default.nix
new file mode 100644
index 000000000000..40d092751bfe
--- /dev/null
+++ b/pkgs/development/python-modules/pin-pink/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  loop-rate-limiters,
+  numpy,
+  pinocchio,
+  qpsolvers,
+  typing-extensions,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pin-pink";
+  version = "4.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stephane-caron";
+    repo = "pink";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XioGci++GEFEJNFPh8ZzLK8Y+CUKAmARAzbILD9fFng=";
+  };
+
+  # pinocchio does not install pypa metadata for now
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail \
+      '"pin >=' \
+      '#"pin >='
+  '';
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    loop-rate-limiters
+    numpy
+    pinocchio
+    qpsolvers
+    typing-extensions
+  ];
+
+  # Need to dowload a lot of data for robot_descriptions
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pink"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python inverse kinematics using Pinocchio and QP solvers";
+    homepage = "https://github.com/stephane-caron/pink";
+    changelog = "https://github.com/stephane-caron/pink/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 052b73ae7e5b..9b5aeadbe3b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13276,6 +13276,8 @@ self: super: with self; {
 
   pims = callPackage ../development/python-modules/pims { };
 
+  pin-pink = callPackage ../development/python-modules/pin-pink { };
+
   pinboard = callPackage ../development/python-modules/pinboard { };
 
   pinecone = callPackage ../development/python-modules/pinecone { };
