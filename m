From: "Ethan P." <eth-p+git@hidden.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages.kwin-better-blur-dx: init at 2.0.0
Date: Fri, 19 Dec 2025 21:38:47 +0000
Message-ID: <472520.patch.5470f3afce03@nixpkgs.nixlore.dev>
In-Reply-To: <472520@nixpkgs.nixlore.dev>
References: <472520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472520/commits/5470f3afce034572214eb630c2893d50e2cbfa7c
X-GitHub-Login: eth-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../kwin-better-blur-dx/default.nix           | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/kde/third-party/kwin-better-blur-dx/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index cbb0d5fff6cf..917af7018ef3 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -95,6 +95,7 @@ let
         karousel = self.callPackage ./third-party/karousel { };
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
+        kwin-better-blur-dx = self.callPackage ./third-party/kwin-better-blur-dx { };
         kzones = self.callPackage ./third-party/kzones { };
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
diff --git a/pkgs/kde/third-party/kwin-better-blur-dx/default.nix b/pkgs/kde/third-party/kwin-better-blur-dx/default.nix
new file mode 100644
index 000000000000..bcfc2edd1498
--- /dev/null
+++ b/pkgs/kde/third-party/kwin-better-blur-dx/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  wrapQtAppsHook,
+  cmake,
+  extra-cmake-modules,
+  kwin,
+  qttools,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kwin-better-blur-dx";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "xarblu";
+    repo = "kwin-effects-better-blur-dx";
+    tag = "v${version}";
+    hash = "sha256-e9Al48mFQF8Kefmw8WyhGNTKcXZs51hKJCRAjzhMvTs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kwin
+    qttools
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Fork of the Plasma 6 blur effect with additional features and bug fixes";
+    homepage = "https://github.com/xarblu/kwin-effects-better-blur-dx";
+    license = with lib.licenses; [
+      gpl2Plus # Some files: https://github.com/search?q=repo%3Axarblu%2Fkwin-effects-better-blur-dx%20SPDX-License-Identifier&type=code
+      gpl3Only # Project: https://github.com/xarblu/kwin-effects-better-blur-dx/blob/main/LICENSE
+    ];
+    maintainers = with lib.maintainers; [ eth-p ];
+  };
+}
