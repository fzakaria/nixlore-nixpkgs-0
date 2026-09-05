From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] kdePackages.aerothemeplasma-icons: init at 6.6.1-unstable-2026-06-20
Date: Sat, 05 Sep 2026 10:45:39 +0000
Message-ID: <560156.patch.3e3a927be629@nixpkgs.nixlore.dev>
In-Reply-To: <560156@nixpkgs.nixlore.dev>
References: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156/commits/3e3a927be6295c5e948e84cb3b70d364343d2987
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../aerothemeplasma-icons/default.nix         | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/kde/third-party/aerothemeplasma-icons/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index da3137daa2f9..486e966449ab 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -93,6 +93,7 @@ let
 
         aeroshell-kwin-components = self.callPackage ./third-party/aeroshell-kwin-components { };
         aerothemeplasma = self.callPackage ./third-party/aerothemeplasma { };
+        aerothemeplasma-icons = self.callPackage ./third-party/aerothemeplasma-icons { };
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
         karousel = self.callPackage ./third-party/karousel { };
diff --git a/pkgs/kde/third-party/aerothemeplasma-icons/default.nix b/pkgs/kde/third-party/aerothemeplasma-icons/default.nix
new file mode 100644
index 000000000000..74ce2087df26
--- /dev/null
+++ b/pkgs/kde/third-party/aerothemeplasma-icons/default.nix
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
+  pname = "aerothemeplasma-icons";
+  version = "6.6.1-unstable-2026-06-20";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    domain = "gitgud.io";
+    group = "aeroshell";
+    owner = "atp";
+    repo = "aerothemeplasma-icons";
+    rev = "96950b8028a5d960cb683280fe5f1d9e33e6b8a2";
+    hash = "sha256-7dfoGD3LQiBQ7/JeM1CwAZ+NNMaAJyAN/SaYIHZl1xg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Windows 7 Icon Theme for AeroThemePlasma";
+    homepage = "https://gitgud.io/aeroshell/atp/aerothemeplasma-icons";
+    license = with lib.licenses; [ unfree ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    platforms = lib.platforms.all;
+  };
+}
