From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.octave_tar: init at 1.0.1
Date: Sat, 07 Mar 2026 19:59:56 +0000
Message-ID: <497679.patch.d4847567a02e@nixpkgs.nixlore.dev>
In-Reply-To: <497679@nixpkgs.nixlore.dev>
References: <497679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497679/commits/d4847567a02e0cd285ba9c848d72128f3b34b814
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/octave_tar/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/octave-modules/octave_tar/default.nix

diff --git a/pkgs/development/octave-modules/octave_tar/default.nix b/pkgs/development/octave-modules/octave_tar/default.nix
new file mode 100644
index 000000000000..fc7929e2b26e
--- /dev/null
+++ b/pkgs/development/octave-modules/octave_tar/default.nix
@@ -0,0 +1,24 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildOctavePackage rec {
+  pname = "octave_tar";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "CNOCTAVE";
+    repo = "octave_tar";
+    tag = version;
+    sha256 = "sha256-uUZnlLeCNUy2LTK+qg9jPQal5IbicKod0hnZ/g8wCyY=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/octave_tar/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    description = "The octave_tar package provides functions for pack and unpack about tar format.";
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 2a779ccac1d2..1339b92f76b0 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -165,6 +165,8 @@ makeScope newScope (
 
     ocl = callPackage ../development/octave-modules/ocl { };
 
+    octave_tar = callPackage ../development/octave-modules/octave_tar { };
+
     octclip = callPackage ../development/octave-modules/octclip { };
 
     octproj = callPackage ../development/octave-modules/octproj { };
