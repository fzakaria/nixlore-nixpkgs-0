From: "Linus Warnatz" <linus@libewa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectorrays: init at 0.2.0-unstable-2025-11-13
Date: Fri, 23 Oct 2026 19:23:16 +0000
Message-ID: <578005.patch.a37e0fe2d45c@nixpkgs.nixlore.dev>
In-Reply-To: <578005@nixpkgs.nixlore.dev>
References: <578005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578005/commits/a37e0fe2d45ccb4e651f8be0eec7a282a6081e1e
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ProjectorRays is a program to unprotect and decompile Macromedia/Adobe
Director/Shockwave assets and scripts.
The latest release is 3 years old and doesn't build, but there was
commit activity 11 months ago, so I'm building from master.

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 ...001-hardcode-commit-hash-in-makefile.patch | 11 ++++
 pkgs/by-name/pr/projectorrays/package.nix     | 54 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/pr/projectorrays/0001-hardcode-commit-hash-in-makefile.patch
 create mode 100644 pkgs/by-name/pr/projectorrays/package.nix

diff --git a/pkgs/by-name/pr/projectorrays/0001-hardcode-commit-hash-in-makefile.patch b/pkgs/by-name/pr/projectorrays/0001-hardcode-commit-hash-in-makefile.patch
new file mode 100644
index 000000000000..691c8db2ab16
--- /dev/null
+++ b/pkgs/by-name/pr/projectorrays/0001-hardcode-commit-hash-in-makefile.patch
@@ -0,0 +1,11 @@
+diff --git a/Makefile b/Makefile
+index 233347e..bc66445 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,5 +1,5 @@
+ VERSION_NUMBER=0.2.1
+-GIT_SHA=$(shell git rev-parse --short HEAD)
++GIT_SHA=6f9bceb
+ 
+ CPPFLAGS+=-DVERSION_NUMBER=$(VERSION_NUMBER) -DGIT_SHA=$(GIT_SHA)
+ CXXFLAGS+=-std=c++17 -Wall -Wextra -Isrc
diff --git a/pkgs/by-name/pr/projectorrays/package.nix b/pkgs/by-name/pr/projectorrays/package.nix
new file mode 100644
index 000000000000..0183bdb2790c
--- /dev/null
+++ b/pkgs/by-name/pr/projectorrays/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  mpg123,
+  zlib,
+  xxd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  # Upstream's latest release is v0.2.0 from 2023-10-30.
+  # (And it doesn't #include <cstdint> => doesn't build.)
+  # However, master has quite recent commits.
+  pname = "projectorrays";
+  version = "0.2.0-unstable-2025-11-13";
+
+  src = fetchFromGitHub {
+    owner = "ProjectorRays";
+    repo = "ProjectorRays";
+    # https://github.com/ProjectorRays/ProjectorRays/issues/62
+    rev = "6f9bcebf626b43719abe2affcbbcb041d154d666";
+    hash = "sha256-n28F2YVo2LfmBGWwVIfPIYYGZNI3cVkwJ3jO02e5t78=";
+  };
+  patches = [
+    # Update this patch anytime you update rev!
+    ./0001-hardcode-commit-hash-in-makefile.patch
+  ];
+
+  buildInputs = [
+    boost
+    mpg123
+    zlib
+  ];
+  nativeBuildInputs = [
+    xxd
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D --mode=755 "projectorrays" --target-directory $out/bin
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Decompiler for Macromedia Shockwave/Macromedia Director/Adobe Shockwave/Adobe Director";
+    homepage = "https://github.com/ProjectorRays/ProjectorRays";
+    mainProgram = "projectorrays";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.libewa ];
+  };
+})
