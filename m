From: =?utf-8?b?0JwuINCn0LDRgNC70YzQtw==?= <charlesmillerspam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snes9x: fix build with GCC 15
Date: Thu, 12 Mar 2026 21:46:44 +0000
Message-ID: <499381.patch.b9bf47ffb9a9@nixpkgs.nixlore.dev>
In-Reply-To: <499381@nixpkgs.nixlore.dev>
References: <499381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499381/commits/b9bf47ffb9a9f76ed2966c14312ba72cab362207
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50b2abd79248bc5e2226cf5acf4a8f2b94153dbe)
---
 pkgs/by-name/sn/snes9x/glslang-include-cstdint.patch | 10 ++++++++++
 pkgs/by-name/sn/snes9x/package.nix                   |  4 ++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/sn/snes9x/glslang-include-cstdint.patch

diff --git a/pkgs/by-name/sn/snes9x/glslang-include-cstdint.patch b/pkgs/by-name/sn/snes9x/glslang-include-cstdint.patch
new file mode 100644
index 000000000000..d6bc643e1eb2
--- /dev/null
+++ b/pkgs/by-name/sn/snes9x/glslang-include-cstdint.patch
@@ -0,0 +1,10 @@
+--- a/external/glslang/SPIRV/SpvBuilder.h
++++ b/external/glslang/SPIRV/SpvBuilder.h
+@@ -61,6 +61,7 @@
+ #include "spirv.hpp"
+ #include "spvIR.h"
+
++#include <cstdint>
+ #include <algorithm>
+ #include <map>
+ #include <stack>
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 84951e4e3ac3..7f3c675d1b58 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-INMVyB3alwmsApO7ToAaUWgh7jlg2MeLxqHCEnUO88U=";
   };
 
+  patches = [
+    ./glslang-include-cstdint.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     python3
