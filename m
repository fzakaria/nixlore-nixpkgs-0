From: "Jotham Lim" <jotham@cothink.ing>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] greyline: init at 0.8.8
Date: Fri, 09 Oct 2026 03:57:58 +0000
Message-ID: <571974.patch.8d521ed77e23@nixpkgs.nixlore.dev>
In-Reply-To: <571974@nixpkgs.nixlore.dev>
References: <571974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571974/commits/8d521ed77e2302953a199485816fb85c207af23a
X-GitHub-Login: Jotham-LEC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gr/greyline/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gr/greyline/package.nix

diff --git a/pkgs/by-name/gr/greyline/package.nix b/pkgs/by-name/gr/greyline/package.nix
new file mode 100644
index 000000000000..68a9c5c1ae79
--- /dev/null
+++ b/pkgs/by-name/gr/greyline/package.nix
@@ -0,0 +1,54 @@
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
+  version = "0.8.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Jotham-LEC";
+    repo = "greyline";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y5quDBb0XiBsLh2PlRvnvrdhrnJo9IPj7FDeYmL4gvU=";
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
