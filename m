From: "xoconoch" <github@cordovault.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscadPackages.bosl: init at unstable-2023-02-19
Date: Wed, 12 Aug 2026 01:27:51 +0000
Message-ID: <551706.patch.31abb2398d18@nixpkgs.nixlore.dev>
In-Reply-To: <551706@nixpkgs.nixlore.dev>
References: <551706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551706/commits/31abb2398d183ba4e1be33c78de732bb0b9e1aad
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openscad-packages/bosl/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/openscad-packages.nix          |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/openscad-packages/bosl/default.nix

diff --git a/pkgs/development/openscad-packages/bosl/default.nix b/pkgs/development/openscad-packages/bosl/default.nix
new file mode 100644
index 000000000000..fb1822aca8d3
--- /dev/null
+++ b/pkgs/development/openscad-packages/bosl/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildOpenSCADPackage,
+  fetchFromGitHub,
+}:
+
+buildOpenSCADPackage (finalAttrs: {
+  pname = "bosl";
+  version = "unstable-2023-02-19";
+  libName = "BOSL";
+
+  installTargets = [ "*.scad" ];
+
+  src = fetchFromGitHub {
+    owner = "revarbat";
+    repo = "BOSL";
+    rev = "4ce427a8a38786e5f74b728c1e33d9fe7d4904d2";
+    hash = "sha256-24vqGt0TPe09K1WTP8fDX2Wx4MlsDnigzx7Ha0mXCOg=";
+  };
+
+  meta = {
+    description = "The Belfry OpenScad Library - A library of tools, shapes, and helpers to make OpenScad easier to use.";
+    homepage = "https://github.com/revarbat/BOSL";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ xoconoch ];
+  };
+})
diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
index 41192ee82791..c603b493feda 100644
--- a/pkgs/top-level/openscad-packages.nix
+++ b/pkgs/top-level/openscad-packages.nix
@@ -12,5 +12,6 @@ lib.makeScope newScope (
   lib.recurseIntoAttrs {
     buildOpenSCADPackage = self.callPackage ../build-support/build-openscad-package { };
     openscad = openscadOrig.override { openscadPackages = self; };
+    bosl = self.callPackage ../development/openscad-packages/bosl { };
   }
 )
