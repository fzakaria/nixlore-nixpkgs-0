From: =?utf-8?b?0JwuINCn0LDRgNC70YzQtw==?= <charlesmillerspam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snes9x: fix build with GCC 15
Date: Tue, 24 Feb 2026 03:28:02 +0000
Message-ID: <493546.patch.50b2abd79248@nixpkgs.nixlore.dev>
In-Reply-To: <493546@nixpkgs.nixlore.dev>
References: <493546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493546/commits/50b2abd79248bc5e2226cf5acf4a8f2b94153dbe
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 316d8a8dc1bd..76eca8ac9e59 100644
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
