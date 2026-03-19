From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tstr: init at 0.4.0.post1
Date: Thu, 19 Mar 2026 01:27:45 +0000
Message-ID: <501193.patch.68c96a05a4d0@nixpkgs.nixlore.dev>
In-Reply-To: <501193@nixpkgs.nixlore.dev>
References: <501193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501193/commits/68c96a05a4d0f553d3f2c704800738f6ee0dfaf5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tstr/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/tstr/default.nix

diff --git a/pkgs/development/python-modules/tstr/default.nix b/pkgs/development/python-modules/tstr/default.nix
new file mode 100644
index 000000000000..f68eb29a87af
--- /dev/null
+++ b/pkgs/development/python-modules/tstr/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tstr";
+  version = "0.4.0.post1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ilotoki0804";
+    repo = "tstr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0IWisLpgJETGCBk1cqOnmlf1yvpNUajEiY+Qn2gxH0w=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "tstr" ];
+
+  meta = {
+    description = "Backports of various template string utilities";
+    license = [ lib.licenses.asl20 ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c13dc795c296..49b96b21c7c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19691,6 +19691,8 @@ self: super: with self; {
 
   tsplib95 = callPackage ../development/python-modules/tsplib95 { };
 
+  tstr = callPackage ../development/python-modules/tstr { };
+
   tt-flash = callPackage ../development/python-modules/tt-flash { };
 
   tt-tools-common = callPackage ../development/python-modules/tt-tools-common { };
