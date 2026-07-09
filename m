From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.datasieve: init at 0.1.9
Date: Thu, 09 Jul 2026 18:39:06 +0000
Message-ID: <540082.patch.7caa94dce1c5@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/7caa94dce1c51074c798da3bce18c4609639dd6c
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datasieve/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/datasieve/default.nix

diff --git a/pkgs/development/python-modules/datasieve/default.nix b/pkgs/development/python-modules/datasieve/default.nix
new file mode 100644
index 000000000000..d55cbb468603
--- /dev/null
+++ b/pkgs/development/python-modules/datasieve/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  poetry-core,
+  pandas,
+  scikit-learn,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datasieve";
+  version = "0.1.9";
+  src = fetchFromGitHub {
+    owner = "emergentmethods";
+    repo = "datasieve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5TNqggX0Yebyn0sBe2BFEZDwXw5EpbPqi6/P1hMcF1U=";
+  };
+  pyproject = true;
+  build-system = [ poetry-core ];
+  buildInputs = [
+    pandas
+    scikit-learn
+  ];
+  meta = {
+    description = "Adding coherence to the SKLearn pipeline";
+    homepage = "https://github.com/emergentmethods/datasieve";
+    changelog = "https://github.com/emergentmethods/datasieve/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e615f3d8370..84ba6d4b3bc5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4212,6 +4212,8 @@ self: super: with self; {
 
   datashader = callPackage ../development/python-modules/datashader { };
 
+  datasieve = callPackage ../development/python-modules/datasieve { };
+
   datasketch = callPackage ../development/python-modules/datasketch { };
 
   datastar-py = callPackage ../development/python-modules/datastar-py { };
