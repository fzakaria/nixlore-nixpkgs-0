From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/59] octavePackages.linear-algebra: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:51 +0000
Message-ID: <508480.patch.7aceb45f66a7@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/7aceb45f66a7d44ce080176d759f5d5dc17b4403
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/linear-algebra/package.nix     | 26 +++++++++++++++++++
 .../octave-modules/linear-algebra/default.nix | 26 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/li/linear-algebra/package.nix
 delete mode 100644 pkgs/development/octave-modules/linear-algebra/default.nix

diff --git a/pkgs/development/octave-modules/by-name/li/linear-algebra/package.nix b/pkgs/development/octave-modules/by-name/li/linear-algebra/package.nix
new file mode 100644
index 000000000000..89416c34c394
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/li/linear-algebra/package.nix
@@ -0,0 +1,26 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "linear-algebra";
+  version = "2.2.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Sc2FpNZxKKo2xRSOshcUPxTg69VgNQvQttJPkGMIsoo=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/linear-algebra/";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    # They claim to have a FreeBSD license, but none of their code seems to have it.
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Additional linear algebra code, including matrix functions";
+  };
+}
diff --git a/pkgs/development/octave-modules/linear-algebra/default.nix b/pkgs/development/octave-modules/linear-algebra/default.nix
deleted file mode 100644
index 89416c34c394..000000000000
--- a/pkgs/development/octave-modules/linear-algebra/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "linear-algebra";
-  version = "2.2.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Sc2FpNZxKKo2xRSOshcUPxTg69VgNQvQttJPkGMIsoo=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/linear-algebra/";
-    license = with lib.licenses; [
-      gpl3Plus
-      lgpl3Plus
-    ];
-    # They claim to have a FreeBSD license, but none of their code seems to have it.
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Additional linear algebra code, including matrix functions";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 44188b8ada6f..dd89ea24a7a9 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      linear-algebra = callPackage ../development/octave-modules/linear-algebra { };
-
       lssa = callPackage ../development/octave-modules/lssa { };
 
       ltfat = callPackage ../development/octave-modules/ltfat {
