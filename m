From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.octave_zstd: init at 1.1.0
Date: Sat, 07 Mar 2026 19:59:57 +0000
Message-ID: <497679.patch.087e2f9cd5c6@nixpkgs.nixlore.dev>
In-Reply-To: <497679@nixpkgs.nixlore.dev>
References: <497679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497679/commits/087e2f9cd5c6618f7aecc72a24055bc5f8d0c8d2
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/octave_zstd/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/octave-modules/octave_zstd/default.nix

diff --git a/pkgs/development/octave-modules/octave_zstd/default.nix b/pkgs/development/octave-modules/octave_zstd/default.nix
new file mode 100644
index 000000000000..c812b8a6cae1
--- /dev/null
+++ b/pkgs/development/octave-modules/octave_zstd/default.nix
@@ -0,0 +1,36 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  # Pkg deps
+  zstd,
+  # Octave deps
+  octave_tar,
+}:
+
+buildOctavePackage rec {
+  pname = "octave_zstd";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "CNOCTAVE";
+    repo = "octave_zstd";
+    tag = version;
+    sha256 = "sha256-h/3PXYZabCe+gpBRJLS2xnvKtZPI1MKtk0Xg7QaPK9E=";
+  };
+
+  buildInputs = [ zstd ];
+
+  requiredOctavePackages = [ octave_tar ];
+
+  postPatch = ''
+    chmod +x src/configure
+  '';
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/octave_zstd/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    description = "The octave_zstd package provides functions for compress and decompress about ZSTD format.";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 1339b92f76b0..5f5a67c812bf 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -167,6 +167,10 @@ makeScope newScope (
 
     octave_tar = callPackage ../development/octave-modules/octave_tar { };
 
+    octave_zstd = callPackage ../development/octave-modules/octave_zstd {
+      inherit (pkgs) zstd;
+    };
+
     octclip = callPackage ../development/octave-modules/octclip { };
 
     octproj = callPackage ../development/octave-modules/octproj { };
