From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.varlink: init at 32.1.0
Date: Mon, 23 Mar 2026 16:42:42 +0000
Message-ID: <502712.patch.4cce35e29c16@nixpkgs.nixlore.dev>
In-Reply-To: <502712@nixpkgs.nixlore.dev>
References: <502712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502712/commits/4cce35e29c1633241bedb2ee91a4a6e8a805b44e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/varlink/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/varlink/default.nix

diff --git a/pkgs/development/python-modules/varlink/default.nix b/pkgs/development/python-modules/varlink/default.nix
new file mode 100644
index 000000000000..47604cfd2f0f
--- /dev/null
+++ b/pkgs/development/python-modules/varlink/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "varlink";
+  version = "32.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "varlink";
+    repo = "python";
+    tag = finalAttrs.version;
+    hash = "sha256-cdTQ5OIhyPts3wuiyWZjEv9ItbHRlKbHd0nW0eAnj6s=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Python implementation of the Varlink protocol";
+    homepage = "https://varlink.org/python";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 34deebf50cdc..1be56f9ce1a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20635,6 +20635,8 @@ self: super: with self; {
 
   varint = callPackage ../development/python-modules/varint { };
 
+  varlink = callPackage ../development/python-modules/varlink { };
+
   vat-moss = callPackage ../development/python-modules/vat-moss { };
 
   vbuild = callPackage ../development/python-modules/vbuild { };
