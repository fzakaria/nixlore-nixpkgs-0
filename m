From: "nooneknows" <157999171+nooneknowspeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glad: init at 2.0.8
Date: Sun, 07 Jun 2026 15:46:23 +0000
Message-ID: <529172.patch.39a6aea8c7f0@nixpkgs.nixlore.dev>
In-Reply-To: <529172@nixpkgs.nixlore.dev>
References: <529172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529172/commits/39a6aea8c7f0f7fe9b35e8c3dbe32fe606900aa6
X-GitHub-Login: nooneknowspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glad/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/gl/glad/package.nix

diff --git a/pkgs/by-name/gl/glad/package.nix b/pkgs/by-name/gl/glad/package.nix
new file mode 100644
index 000000000000..b01896c7ff8e
--- /dev/null
+++ b/pkgs/by-name/gl/glad/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "glad";
+  version = "2.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Dav1dde";
+    repo = "glad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aWqqOtNbaWMIKN1KAnXfTbDOgcZ87XaXwVGVgePzLDE=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    jinja2
+  ];
+
+  # makeWrapperArgs = [
+  #   "--add-flags"
+  #   "--quiet"
+  # ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Multi-Language Vulkan/GL/GLES/EGL/GLX/WGL Loader-Generator based on the official specs";
+    homepage = "https://gen.glad.sh/";
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [
+      nooneknowspeter
+    ];
+    mainProgram = "glad";
+  };
+})
