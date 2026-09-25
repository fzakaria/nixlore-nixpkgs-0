From: "Jotham Lim" <jotham@cothink.ing>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] greyline: init at 0.8.7
Date: Fri, 25 Sep 2026 06:50:25 +0000
Message-ID: <566729.patch.eb553fc17a79@nixpkgs.nixlore.dev>
In-Reply-To: <566729@nixpkgs.nixlore.dev>
References: <566729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566729/commits/eb553fc17a792fdffa399696f1c49ad4a739a042
X-GitHub-Login: Jotham-LEC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gr/greyline/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gr/greyline/package.nix

diff --git a/pkgs/by-name/gr/greyline/package.nix b/pkgs/by-name/gr/greyline/package.nix
new file mode 100644
index 000000000000..1c116c9a2d0c
--- /dev/null
+++ b/pkgs/by-name/gr/greyline/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  fontconfig,
+  nodejs,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "greyline";
+  version = "0.8.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Jotham-LEC";
+    repo = "greyline";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mUA3yuAbBnar157/3OOmc/ltZA5IdM1T+40KqzYEqFs=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    pillow
+    tomlkit
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ fontconfig ])
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    nodejs
+  ];
+
+  pythonImportsCheck = [ "greyline" ];
+
+  meta = {
+    description = "Live world-time desktop wallpaper for Wayland and X11";
+    longDescription = ''
+      A recreation of the IBM/ThinkPad World Time Active Desktop -- A live world-time desktop wallpaper with clocks for your cities, with day/night terminator.
+    '';
+    homepage = "https://github.com/Jotham-LEC/greyline";
+    changelog = "https://github.com/Jotham-LEC/greyline/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ Jotham-LEC ];
+    mainProgram = "greyline";
+    platforms = lib.platforms.linux;
+  };
+})
