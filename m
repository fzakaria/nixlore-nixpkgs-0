From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmsdos: init at unstable-2021-02-06
Date: Fri, 15 Aug 2025 12:12:46 +0000
Message-ID: <433974.patch.55571c837dc9@nixpkgs.nixlore.dev>
In-Reply-To: <433974@nixpkgs.nixlore.dev>
References: <433974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433974/commits/55571c837dc99fe421618a350c223b502b04393b
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/dm/dmsdos/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/dm/dmsdos/package.nix

diff --git a/pkgs/by-name/dm/dmsdos/package.nix b/pkgs/by-name/dm/dmsdos/package.nix
new file mode 100644
index 000000000000..44b7bb9bdad5
--- /dev/null
+++ b/pkgs/by-name/dm/dmsdos/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dmsdos";
+  version = "unstable-2021-02-06";
+
+  src = fetchFromGitHub {
+    owner = "sandsmark";
+    repo = "dmsdos";
+    rev = "c9044d509969d3d1467b781c08233e15c1da7a13";
+    hash = "sha256-oGVkDf1gFaSMRpvHq4GNLN8htBm/sYawZeVwiqQxjL8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Linux utilities to handle dos/win95 doublespace/drivespace/stacker";
+    homepage = "https://github.com/sandsmark/dmsdos.git";
+    changelog = "https://github.com/sandsmark/dmsdos/blob/${finalAttrs.src.rev}/NEWS";
+    license = with lib.licenses; [
+      lgpl2
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "dmsdos";
+    platforms = lib.platforms.all;
+    badPlatforms = lib.platforms.darwin;
+  };
+})
