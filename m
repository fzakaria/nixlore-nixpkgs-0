From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lkrg-logger: init at 1.0.1
Date: Tue, 29 Sep 2026 20:40:47 +0000
Message-ID: <568377.patch.844f780ac8e6@nixpkgs.nixlore.dev>
In-Reply-To: <568377@nixpkgs.nixlore.dev>
References: <568377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568377/commits/844f780ac8e6ec5cf7dcc42e2f149b8cb136b4e3
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-1)
---
 pkgs/by-name/lk/lkrg-logger/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/lk/lkrg-logger/package.nix

diff --git a/pkgs/by-name/lk/lkrg-logger/package.nix b/pkgs/by-name/lk/lkrg-logger/package.nix
new file mode 100644
index 000000000000..7a848b55e2cd
--- /dev/null
+++ b/pkgs/by-name/lk/lkrg-logger/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchpatch2,
+  linuxPackages,
+}:
+
+stdenv.mkDerivation {
+  pname = "lkrg-logger";
+  inherit (linuxPackages.lkrg) version src;
+
+  sourceRoot = "source/logger";
+
+  patches = [
+    # Fix build with GCC 15
+    (fetchpatch2 {
+      name = "fix-build-with-gcc-15.patch";
+      url = "https://github.com/lkrg-org/lkrg/commit/5689a8e949d9460a167419087c2ba629cae49b29.patch?full_index=1";
+      relative = "logger";
+      hash = "sha256-cthJEDmV9bIYIGEXrJR5J4gUxJRwJSYAVDwmVQFqtfE=";
+    })
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "PREFIX=${placeholder "out"}"
+    "SBINDIR=${placeholder "out"}/bin"
+  ];
+
+  meta = {
+    description = "Receiver and tools for the remote logging of the Linux Kernel Runtime Guard";
+    homepage = "https://lkrg.org/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lkrg-logger";
+  };
+}
