From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plutofilter: init at 0-unstable-2025-08-02
Date: Thu, 24 Jul 2025 02:44:58 +0000
Message-ID: <427946.patch.57df5a70f177@nixpkgs.nixlore.dev>
In-Reply-To: <427946@nixpkgs.nixlore.dev>
References: <427946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427946/commits/57df5a70f1778e0b377d75b9692891426f147de1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plutofilter/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pl/plutofilter/package.nix

diff --git a/pkgs/by-name/pl/plutofilter/package.nix b/pkgs/by-name/pl/plutofilter/package.nix
new file mode 100644
index 000000000000..6806efd08c44
--- /dev/null
+++ b/pkgs/by-name/pl/plutofilter/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  testers,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plutofilter";
+  version = "0-unstable-2025-08-02";
+
+  src = fetchFromGitHub {
+    owner = "sammycage";
+    repo = "plutofilter";
+    rev = "73026ecc2b4c1ec22d9fc395003689b351a750b8";
+    hash = "sha256-FQbKsDB27E45K9lVnKDN0gr4bxn/mcNm0EK2w6QzrqM=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "single-header, zero-allocation image filter library";
+    homepage = "https://github.com/sammycage/plutofilter";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    pkgConfigModules = [ "plutofilter" ];
+    maintainers = with lib.maintainers; [
+      RossSmyth
+    ];
+  };
+})
