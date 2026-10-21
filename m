From: "rugbedbugg" <yes.par781@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ly-lock: init at 0.1.1
Date: Wed, 21 Oct 2026 17:14:32 +0000
Message-ID: <576925.patch.9777d41eb35a@nixpkgs.nixlore.dev>
In-Reply-To: <576925@nixpkgs.nixlore.dev>
References: <576925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576925/commits/9777d41eb35a09c1c234f8895de7e9bed092151b
X-GitHub-Login: rugbedbugg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ly-lock is a Wayland lock screen that draws the ly display manager's login screen, reading ly's own config.ini.

https://github.com/rugbedbugg/ly-lock

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ly/ly-lock/package.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ly/ly-lock/package.nix

diff --git a/pkgs/by-name/ly/ly-lock/package.nix b/pkgs/by-name/ly/ly-lock/package.nix
new file mode 100644
index 000000000000..137f1a24fed2
--- /dev/null
+++ b/pkgs/by-name/ly/ly-lock/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gtk4,
+  gtk4-layer-shell,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ly-lock";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rugbedbugg";
+    repo = "ly-lock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GQS5POZzOM8u+3uRNWHsIvKpS32TxCpo4/Vw9SAaPdQ=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+  ];
+
+  dependencies = with python3Packages; [
+    numpy
+    pygobject3
+    pyopengl
+    python-pam
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --set LY_LOCK_LAYER_SHELL ${gtk4-layer-shell}/lib/libgtk4-layer-shell.so.0
+    )
+  '';
+
+  postInstall = ''
+    install -Dm644 pam/ly-lock $out/etc/pam.d/ly-lock
+  '';
+
+  pythonImportsCheck = [ "ly_lock" ];
+
+  meta = {
+    description = "Wayland lock screen that looks and behaves like the ly display manager";
+    homepage = "https://github.com/rugbedbugg/ly-lock";
+    changelog = "https://github.com/rugbedbugg/ly-lock/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ rugbedbugg ];
+    mainProgram = "ly-lock";
+    platforms = lib.platforms.linux;
+  };
+})
