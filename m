From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/59] octavePackages.queueing: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:09 +0000
Message-ID: <508480.patch.634c2108313d@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/634c2108313d7473020e9fda7341ff366749eb48
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/qu/queueing/package.nix           | 33 +++++++++++++++++++
 .../octave-modules/queueing/default.nix       | 33 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/qu/queueing/package.nix
 delete mode 100644 pkgs/development/octave-modules/queueing/default.nix

diff --git a/pkgs/development/octave-modules/by-name/qu/queueing/package.nix b/pkgs/development/octave-modules/by-name/qu/queueing/package.nix
new file mode 100644
index 000000000000..a14e2c3beeb2
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/qu/queueing/package.nix
@@ -0,0 +1,33 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "queueing";
+  version = "1.2.8";
+
+  src = fetchurl {
+    url = "https://github.com/mmarzolla/queueing/releases/download/${version}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-kJGURTYig+aImnjXu8ldyqFAJDqV+fpUzR+h6OdvwzM=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/queueing/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Provides functions for queueing networks and Markov chains analysis";
+    longDescription = ''
+      The queueing package provides functions for queueing networks and Markov
+      chains analysis. This package can be used to compute steady-state
+      performance measures for open, closed and mixed networks with single or
+      multiple job classes. Mean Value Analysis (MVA), convolution, and various
+      bounding techniques are implemented. Furthermore, several transient and
+      steady-state performance measures for Markov chains can be computed, such
+      as state occupancy probabilities, mean time to absorption, time-averaged
+      sojourn times and so forth. Discrete- and continuous-time Markov chains
+      are supported.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/queueing/default.nix b/pkgs/development/octave-modules/queueing/default.nix
deleted file mode 100644
index a14e2c3beeb2..000000000000
--- a/pkgs/development/octave-modules/queueing/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "queueing";
-  version = "1.2.8";
-
-  src = fetchurl {
-    url = "https://github.com/mmarzolla/queueing/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-kJGURTYig+aImnjXu8ldyqFAJDqV+fpUzR+h6OdvwzM=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/queueing/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Provides functions for queueing networks and Markov chains analysis";
-    longDescription = ''
-      The queueing package provides functions for queueing networks and Markov
-      chains analysis. This package can be used to compute steady-state
-      performance measures for open, closed and mixed networks with single or
-      multiple job classes. Mean Value Analysis (MVA), convolution, and various
-      bounding techniques are implemented. Furthermore, several transient and
-      steady-state performance measures for Markov chains can be computed, such
-      as state occupancy probabilities, mean time to absorption, time-averaged
-      sojourn times and so forth. Discrete- and continuous-time Markov chains
-      are supported.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index bc9e8259b04f..7dd74447b8bc 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      queueing = callPackage ../development/octave-modules/queueing { };
-
       signal = callPackage ../development/octave-modules/signal { };
 
       sockets = callPackage ../development/octave-modules/sockets { };
