From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] shlomif-cmake-modules: init at 0-unstable-2023-01-03
Date: Mon, 18 Aug 2025 12:36:47 +0000
Message-ID: <434723.patch.9bd702cd94f8@nixpkgs.nixlore.dev>
In-Reply-To: <434723@nixpkgs.nixlore.dev>
References: <434723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434723/commits/9bd702cd94f810212620ff15b1fa3c99bf90366a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shlomif-cmake-modules/package.nix      | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sh/shlomif-cmake-modules/package.nix

diff --git a/pkgs/by-name/sh/shlomif-cmake-modules/package.nix b/pkgs/by-name/sh/shlomif-cmake-modules/package.nix
new file mode 100644
index 000000000000..270ce2db7db1
--- /dev/null
+++ b/pkgs/by-name/sh/shlomif-cmake-modules/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "shlomif-cmake-modules";
+  version = "0-unstable-2023-01-03";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "shlomif";
+    repo = "shlomif-cmake-modules";
+    rev = "2fa3e9be1a1df74ad0e10f0264bfa60e1e3a755c";
+    hash = "sha256-MNGpegbZRwfD8A3VHVNYrDULauLST3Nt18/3Ht6mpZw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D $src/shlomif-cmake-modules/* -t $out/lib/cmake
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "CMake modules which are used across Shlomi Fish’s projects";
+    homepage = "https://github.com/shlomif/shlomif-cmake-modules";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+}
