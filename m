From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vcs2l: init at 1.1.7
Date: Fri, 13 Mar 2026 17:52:23 +0000
Message-ID: <499630.patch.fcc0c90b632e@nixpkgs.nixlore.dev>
In-Reply-To: <499630@nixpkgs.nixlore.dev>
References: <499630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499630/commits/fcc0c90b632e922c43dd855c8caf164667ac39c4
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcs2l/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/vc/vcs2l/package.nix

diff --git a/pkgs/by-name/vc/vcs2l/package.nix b/pkgs/by-name/vc/vcs2l/package.nix
new file mode 100644
index 000000000000..745bb39ac07f
--- /dev/null
+++ b/pkgs/by-name/vc/vcs2l/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  git,
+  breezy,
+  subversion,
+}:
+
+with python3Packages;
+
+buildPythonApplication (finalAttrs: {
+  pname = "vcs2l";
+  version = "1.1.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    sha256 = "1d86e685f9e01dda271b89df1b2bd42ca5555f5c0dcbef5cc727d443f25738cd";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = [
+    pyyaml
+    setuptools # pkg_resources is imported during runtime
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      git
+      breezy
+      subversion
+    ])
+  ];
+
+  doCheck = false; # requires network
+
+  pythonImportsCheck = [ "vcs2l" ];
+
+  meta = {
+    description = "Provides a command line tool to invoke vcs commands on multiple repositories";
+    homepage = "https://github.com/ros-infrastructure/vcs2l";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      esteve
+      sivteck
+    ];
+  };
+})
