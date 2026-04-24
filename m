From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtme-ng: init at 1.41
Date: Fri, 24 Apr 2026 07:34:30 +0000
Message-ID: <513012.patch.39185f5ccc4a@nixpkgs.nixlore.dev>
In-Reply-To: <513012@nixpkgs.nixlore.dev>
References: <513012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513012/commits/39185f5ccc4a3f3a665172894cb6aa876d75f931
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtme-ng/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/vi/virtme-ng/package.nix

diff --git a/pkgs/by-name/vi/virtme-ng/package.nix b/pkgs/by-name/vi/virtme-ng/package.nix
new file mode 100644
index 000000000000..8c42569462ed
--- /dev/null
+++ b/pkgs/by-name/vi/virtme-ng/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "virtme-ng";
+  version = "1.41";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "arighi";
+    repo = "virtme-ng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/R+2ND/N+exF9eDSxAN8LR3cDuxBvpGSkiXcckyq8TY=";
+    fetchSubmodules = true;
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    argparse-manpage
+    requests
+    setuptools
+  ];
+
+  optional-dependencies = with python3Packages; {
+    mcp = [
+      anyio
+      mcp
+    ];
+  };
+
+  pythonImportsCheck = [
+    "virtme_ng"
+  ];
+
+  meta = {
+    description = "Quickly build and run kernels inside a virtualized snapshot of your live system";
+    longDescription = ''
+      virtme-ng is a tool that allows to easily and quickly recompile and test
+      a Linux kernel, starting from the source code.
+
+      It allows recompiling the kernel in few minutes (rather than hours), then
+      the kernel is automatically started in a virtualized environment that is
+      an exact copy-on-write copy of your live system, which means that any
+      changes made to the virtualized environment do not affect the host
+      system.
+    '';
+    homepage = "https://github.com/arighi/virtme-ng";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ eljamm ];
+    mainProgram = "virtme-ng";
+  };
+})
