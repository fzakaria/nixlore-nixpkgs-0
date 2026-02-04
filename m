From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libweaver: init at 0-unstable-2025-12-18
Date: Wed, 04 Feb 2026 03:05:48 +0000
Message-ID: <486810.patch.6a24706da134@nixpkgs.nixlore.dev>
In-Reply-To: <486810@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810/commits/6a24706da13451c8ba15d51e7daad59a154e35dd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libweaver/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libweaver/package.nix

diff --git a/pkgs/by-name/li/libweaver/package.nix b/pkgs/by-name/li/libweaver/package.nix
new file mode 100644
index 000000000000..bea881edb092
--- /dev/null
+++ b/pkgs/by-name/li/libweaver/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  testers,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libweaver";
+  version = "0-unstable-2025-12-18";
+
+  src = fetchFromGitHub {
+    owner = "isledecomp";
+    repo = "SIEdit";
+    rev = "2c32d65dbab577bf3a8701bc8bcae9034a7815d9";
+    hash = "sha256-qtE7c/LCQBhVWgbdmu4e5mCo+4Pz6QkAY29dHG/Fi/U=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LIBWEAVER_BUILD_APP" false)
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { harcodeZeroVersion = true; };
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "libweaver" ];
+    };
+  };
+
+  meta = {
+    description = "library for interacting with SI files";
+    homepage = "https://github.com/isledecomp/SIEdit/tree/master/include/libweaver";
+    license = lib.licenses.gpl3Only;
+    maintainers = [
+      lib.maintainers.RossSmyth
+    ];
+  };
+})
