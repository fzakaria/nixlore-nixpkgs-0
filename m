From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] durdraw: init at 0.29.0
Date: Sat, 21 Mar 2026 01:18:44 +0000
Message-ID: <501816.patch.c7dfd8291c6e@nixpkgs.nixlore.dev>
In-Reply-To: <501816@nixpkgs.nixlore.dev>
References: <501816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501816/commits/c7dfd8291c6ed5fd0bfa62a0316e58105b684f76
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/durdraw/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/du/durdraw/package.nix

diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
new file mode 100644
index 000000000000..d32c8dd52731
--- /dev/null
+++ b/pkgs/by-name/du/durdraw/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  ansilove,
+  tzdata,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "durdraw";
+  version = "0.29.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cmang";
+    repo = "durdraw";
+    tag = finalAttrs.version;
+    hash = "sha256-a+4DGWBD5XLaNAfTN/fmI/gALe76SCoWrnjyglNhVPY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    pillow
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath [ ansilove ]}"
+  ];
+
+  nativeCheckInputs =
+    (with python3Packages; [
+      pytestCheckHook
+    ])
+    ++ [ tzdata ];
+
+  pytestFlagsArray = [ "test/" ];
+
+  preCheck = ''
+    export TZDIR=${tzdata}/share/zoneinfo
+  '';
+
+  pythonImportsCheck = [ "durdraw" ];
+
+  meta = {
+    description = "ASCII, ANSI and Unicode art editor for Unix terminals with animation support";
+    longDescription = ''
+      Terminal-based ASCII, ANSI and Unicode art editor for Unix-like systems.
+      Supports frame-based animation, custom themes, 256-color and 16-color
+      modes, terminal mouse input, IRC color export, Unicode and Code Page 437
+      block characters, and PNG/GIF export via ansilove.
+    '';
+    homepage = "https://durdraw.org";
+    changelog = "https://github.com/cmang/durdraw/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ rane ];
+    mainProgram = "durdraw";
+    platforms = lib.platforms.unix;
+  };
+})
