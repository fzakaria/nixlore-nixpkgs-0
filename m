From: "Donncha O'Toole" <donncha@focalise.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotmatch: init at 0.2.2
Date: Sat, 22 Aug 2026 14:29:03 +0000
Message-ID: <555413.patch.eb186d30bd2d@nixpkgs.nixlore.dev>
In-Reply-To: <555413@nixpkgs.nixlore.dev>
References: <555413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555413/commits/eb186d30bd2da99adad6a61c2756f0c185af8f55
X-GitHub-Login: dnncha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotmatch/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/do/dotmatch/package.nix

diff --git a/pkgs/by-name/do/dotmatch/package.nix b/pkgs/by-name/do/dotmatch/package.nix
new file mode 100644
index 000000000000..8c290a17a73e
--- /dev/null
+++ b/pkgs/by-name/do/dotmatch/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  zlib,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "dotmatch";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-xEGqr7aynbUVYNP8aMUqitAe0PCBWKiVRMHZNm8S/Og=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ python3Packages.tomli ];
+
+  buildInputs = [ zlib ];
+
+  pythonImportsCheck = [
+    "assaycode"
+    "dotmatch"
+    "quickdna"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  postInstallCheck = ''
+    test "$($out/bin/dotmatch dist ACGT AGGT)" = 1
+  '';
+
+  meta = {
+    description = "Known-target short-DNA assignment from FASTQ";
+    homepage = "https://github.com/dnncha/dotmatch";
+    license = lib.licenses.asl20;
+    mainProgram = "dotmatch";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ dnncha ];
+  };
+})
