From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.femoctave: init at 2.1.8
Date: Fri, 13 Mar 2026 14:25:00 +0000
Message-ID: <499569.patch.208a693a5785@nixpkgs.nixlore.dev>
In-Reply-To: <499569@nixpkgs.nixlore.dev>
References: <499569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499569/commits/208a693a5785e6cdab3cec83e1899526fa7ef25f
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/femoctave/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/octave-modules/femoctave/default.nix

diff --git a/pkgs/development/octave-modules/femoctave/default.nix b/pkgs/development/octave-modules/femoctave/default.nix
new file mode 100644
index 000000000000..b867d2f2c40c
--- /dev/null
+++ b/pkgs/development/octave-modules/femoctave/default.nix
@@ -0,0 +1,46 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  # deps
+  triangle,
+  withTriangle ? false,
+}:
+
+buildOctavePackage rec {
+  pname = "femoctave";
+  version = "2.1.8";
+
+  src = fetchFromGitHub {
+    owner = "AndreasStahel";
+    repo = "FEMoctave";
+    tag = "v.${version}";
+    sha256 = "sha256-7N1tY5z1TnQyRbbzh40HgNLThGi/VdILfEqjDe05xL4=";
+  };
+
+  propagatedBuildInputs =
+    [ ]
+    ++ lib.optionals withTriangle [
+      triangle
+    ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=v.(.*)" ]; };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/femoctave/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      ravenjoad
+      WiredMic
+    ];
+    description = "Use FEM for solving boundary value problems in two space dimensions.";
+    longDescription = ''
+      Use FEM for solving boundary value problems in two space dimensions.
+
+      Note:
+      If using the Triangle features of femoctave use
+        octavePackages.femotave.override { withTriangle = true; }
+    '';
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 4d1a19bdf688..fd47b38c73c0 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -96,6 +96,10 @@ makeScope newScope (
 
     econometrics = callPackage ../development/octave-modules/econometrics { };
 
+    femoctave = callPackage ../development/octave-modules/femoctave {
+      inherit (pkgs) triangle;
+    };
+
     financial = callPackage ../development/octave-modules/financial { };
 
     fits = callPackage ../development/octave-modules/fits { };
