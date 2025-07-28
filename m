From: "Alejandro Soto" <alejandro@34project.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rv8: init at 0-unstable-2018-09-22
Date: Mon, 28 Jul 2025 18:36:16 +0000
Message-ID: <429161.patch.5556c1b67c59@nixpkgs.nixlore.dev>
In-Reply-To: <429161@nixpkgs.nixlore.dev>
References: <429161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429161/commits/5556c1b67c597f1ddc4b0ca2bb09c96b00cac258
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rv/rv8/package.nix              | 48 ++++++++++++++++++++
 pkgs/by-name/rv/rv8/rv8-include-limits.patch | 24 ++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/rv/rv8/package.nix
 create mode 100644 pkgs/by-name/rv/rv8/rv8-include-limits.patch

diff --git a/pkgs/by-name/rv/rv8/package.nix b/pkgs/by-name/rv/rv8/package.nix
new file mode 100644
index 000000000000..f1b690711f07
--- /dev/null
+++ b/pkgs/by-name/rv/rv8/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "rv8";
+  version = "0-unstable-2018-09-22";
+
+  src = fetchFromGitHub {
+    owner = "michaeljclark";
+    repo = "rv8";
+    rev = "834259098a5c182874aac97d82a164d144244e1a";
+    hash = "sha256-I1lMKxfu+04Ap9WNjr8S1FLcUpQ3pVlTu61L/LFFGJ0=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # src/gen/gen-{cc,fpu-test}.cc fail to build because they mention
+    # std::numeric_limits without first including the <limits> header
+    ./rv8-include-limits.patch
+  ];
+
+  makeFlags = [
+    "AR=${stdenv.cc.targetPrefix}ar"
+    "DEST_DIR=$(out)"
+  ];
+
+  enableParallelBuilding = true;
+
+  preInstall = ''
+    mkdir -p $out/{bin,lib}
+  '';
+
+  meta = {
+    description = "RISC-V simulator for x86-64";
+    longDescription = ''
+      rv8 is a RISC-V simulation suite comprising a high performance x86-64 binary
+      translator, a user mode simulator, a full system emulator, an ELF binary
+      analysis tool and ISA metadata.
+    '';
+
+    homepage = "https://michaeljclark.github.io/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.x86_64;
+    maintainers = with lib.maintainers; [ _3442 ];
+  };
+}
diff --git a/pkgs/by-name/rv/rv8/rv8-include-limits.patch b/pkgs/by-name/rv/rv8/rv8-include-limits.patch
new file mode 100644
index 000000000000..c7f10049b182
--- /dev/null
+++ b/pkgs/by-name/rv/rv8/rv8-include-limits.patch
@@ -0,0 +1,24 @@
+diff --git a/src/gen/gen-cc.cc b/src/gen/gen-cc.cc
+index fd9f948..44c8bf7 100644
+--- a/src/gen/gen-cc.cc
++++ b/src/gen/gen-cc.cc
+@@ -12,6 +12,7 @@
+ #include <deque>
+ #include <map>
+ #include <set>
++#include <limits>
+
+ #include "util.h"
+ #include "cmdline.h"
+diff --git a/src/gen/gen-fpu-test.cc b/src/gen/gen-fpu-test.cc
+index f1b8f84..d0a2f32 100644
+--- a/src/gen/gen-fpu-test.cc
++++ b/src/gen/gen-fpu-test.cc
+@@ -12,6 +12,7 @@
+ #include <deque>
+ #include <map>
+ #include <set>
++#include <limits>
+
+ #include "util.h"
+ #include "cmdline.h"
