From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] kdePackages.aerothemeplasma-sounds: init at 6.6.1-unstable-2026-02-27
Date: Sat, 05 Sep 2026 10:45:40 +0000
Message-ID: <560156.patch.70dfb686b7f9@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/70dfb686b7f94c76ff363d1045801105513d90dc
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../aerothemeplasma-sounds/default.nix        | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/kde/third-party/aerothemeplasma-sounds/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 486e966449ab..f370f27439d4 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -94,6 +94,7 @@ let
         aeroshell-kwin-components = self.callPackage ./third-party/aeroshell-kwin-components { };
         aerothemeplasma = self.callPackage ./third-party/aerothemeplasma { };
         aerothemeplasma-icons = self.callPackage ./third-party/aerothemeplasma-icons { };
+        aerothemeplasma-sounds = self.callPackage ./third-party/aerothemeplasma-sounds { };
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
         karousel = self.callPackage ./third-party/karousel { };
diff --git a/pkgs/kde/third-party/aerothemeplasma-sounds/default.nix b/pkgs/kde/third-party/aerothemeplasma-sounds/default.nix
new file mode 100644
index 000000000000..24c7868cf30d
--- /dev/null
+++ b/pkgs/kde/third-party/aerothemeplasma-sounds/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "aerothemeplasma-sounds";
+  version = "6.6.1-unstable-2026-02-27";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitgud.io";
+    group = "aeroshell";
+    owner = "atp";
+    repo = "aerothemeplasma-sounds";
+    rev = "55d2f5fd15f53cccbbb13388941b930442db1159";
+    hash = "sha256-z73owMl2+mAQJKGgjuJAmPIYOYuoVug0nWZ3WqWY0DY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Windows 7 Sound Theme Collection for AeroThemePlasma";
+    homepage = "https://gitgud.io/aeroshell/atp/aerothemeplasma-sounds";
+    license = with lib.licenses; [ unfree ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.all;
+  };
+}
