From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibtool: init at 1.1.3
Date: Tue, 17 Mar 2026 02:00:29 +0000
Message-ID: <500597.patch.d3a1f5d68af6@nixpkgs.nixlore.dev>
In-Reply-To: <500597@nixpkgs.nixlore.dev>
References: <500597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500597/commits/d3a1f5d68af6bdfb109d3007143db93a421e4071
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibtool/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ib/ibtool/package.nix

diff --git a/pkgs/by-name/ib/ibtool/package.nix b/pkgs/by-name/ib/ibtool/package.nix
new file mode 100644
index 000000000000..72fd44e9bd15
--- /dev/null
+++ b/pkgs/by-name/ib/ibtool/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  icu,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ibtool";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "viraptor";
+    repo = "ibtool";
+    tag = finalAttrs.version;
+    hash = "sha256-O2CCuM34U5EbqgkFXs/vokM2Q1bv5mqBgFqfhDP463Y=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    lxml
+  ];
+
+  runtimeDependencies = [
+    icu
+  ];
+
+  meta = {
+    description = "Apple's ibtool reimplementation";
+    homepage = "https://github.com/viraptor/ibtool";
+    license = [ lib.licenses.mit ];
+    mainProgram = "ibtool";
+    maintainers = [ lib.maintainers.viraptor ];
+  };
+})
