From: "BugsAplenty" <28706245+BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Sun, 04 Oct 2026 03:01:34 +0000
Message-ID: <570031.patch.07018df306cd@nixpkgs.nixlore.dev>
In-Reply-To: <570031@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031/commits/07018df306cd5e15a8ede75dfd8e2dd14fa6ac6f
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Perplexity (GLM 5.3 Thinking)
---
 pkgs/by-name/li/libserial/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/li/libserial/package.nix

diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix
new file mode 100644
index 000000000000..54cec5987d57
--- /dev/null
+++ b/pkgs/by-name/li/libserial/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  doxygen,
+  graphviz,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libserial";
+  version = "1.0.0-unstable-2025-09-02";
+
+  src = fetchFromGitHub {
+    owner = "crayzeewulf";
+    repo = "libserial";
+    # The v1.0.0 tag (most recent tag) lacks the <cstdint> fix and the CMake options
+    # for docs, tests, and Python bindings. Pin a later commit.
+    rev = "50e0f443666d48d7c7e181dc73a6b35700517fae";
+    hash = "sha256-i4Ty3X5uj1m3EzDbgS5tt+JiDGvoJf0TCf3pC5oyS0s=";
+  };
+
+  patches = [
+    # Fix libserial.pc paths when GNUInstallDirs values are absolute (as in
+    # Nixpkgs) and install the generated Doxygen HTML. Drop once merged
+    # upstream and pinned.
+    # https://github.com/crayzeewulf/libserial/pull/204
+    (fetchpatch {
+      url = "https://github.com/crayzeewulf/libserial/commit/82ab2e86b97d89f3360f4398420806edef02722f.patch";
+      hash = "sha256-OOxcF4+79LzcFC52AVGG1qm+oopLWiOtIUf1IusMVFc=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+  ];
+
+  cmakeFlags = [
+    # Upstream tests open hardcoded serial devices (/dev/ttyUSB0, /dev/ttyUSB1)
+    # that don't exist in the build sandbox.
+    (lib.cmakeBool "LIBSERIAL_ENABLE_TESTING" false)
+    (lib.cmakeBool "LIBSERIAL_PYTHON_ENABLE" false)
+    (lib.cmakeBool "LIBSERIAL_BUILD_EXAMPLES" false)
+  ];
+
+  meta = {
+    description = "Serial port programming in C++";
+    homepage = "https://github.com/crayzeewulf/libserial";
+    changelog = "https://github.com/crayzeewulf/libserial/compare/v1.0.0...${finalAttrs.src.rev}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      bugsaplenty
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
