From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbugs: drop
Date: Sat, 24 Oct 2026 05:44:55 +0000
Message-ID: <578178.patch.b428d4ae8141@nixpkgs.nixlore.dev>
In-Reply-To: <578178@nixpkgs.nixlore.dev>
References: <578178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578178/commits/b428d4ae81412760766a20c51f0e4b83e339e367
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/openbugs/default.nix     | 31 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/science/machine-learning/openbugs/default.nix

diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
deleted file mode 100644
index 3aba254a69e2..000000000000
--- a/pkgs/applications/science/machine-learning/openbugs/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "OpenBUGS";
-  version = "3.2.3";
-
-  outputs = [ "out" ];
-
-  src = fetchFromGitHub {
-    owner = "jsta";
-    repo = "openbugs";
-    rev = "cd921342ba13ee89ee60f9aebd2e96c42bd59ae3";
-    sha256 = "sha256-11LrScN1kvtq0Fo7RWGjbQO0U5b5brCbipl5pdZnrFs=";
-  };
-
-  meta = {
-    description = "Software package for performing Bayesian analysis and simulation using Markov Chain Monte Carlo";
-    homepage = "https://github.com/jsta/openbugs/";
-    changelog = "https://github.com/jsta/openbugs/blob/master/ChangeLog";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ andresnav ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4383cc957067..803103a326ad 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2004,6 +2004,7 @@ mapAliases {
   openbabel3 = openbabel; # Added 2025-09-17
   openbox-menu = throw "'openbox-menu' has been removed as it was archived upstream and depended on gtk2"; # Added 2026-07-26
   openbsdCross = throw "'openbsdCross' has been renamed to/replaced by 'openbsd'"; # Converted to throw 2025-10-27
+  openbugs = throw "'openbugs' has been removed because it has been archived upstream on 2019-06-07"; # Added 2026-10-24
   opencl-clang = throw "opencl-clang has been integrated into intel-graphics-compiler"; # Added 2025-09-10
   opencollada = throw "opencollada has been removed, as it is unmaintained upstream"; # Added 2026-04-26
   opencollada-blender = throw "opencollada-blender has been removed, as it is unmaintained upstream"; # Added 2026-04-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2863dfb8e605..a26cbea76d0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1001,8 +1001,6 @@ with pkgs;
 
   mkosi-full = mkosi.override { withQemu = true; };
 
-  openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
-
   openusd = python3Packages.openusd.override {
     withTools = true;
     withUsdView = true;
