From: "Youwes09" <yuvi.shen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] packmol: init at 20.15.2
Date: Mon, 29 Dec 2025 05:06:37 +0000
Message-ID: <474965.patch.5eb8082fa54d@nixpkgs.nixlore.dev>
In-Reply-To: <474965@nixpkgs.nixlore.dev>
References: <474965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474965/commits/5eb8082fa54d531c4df2c4f537e53db4c730fa48
X-GitHub-Login: Youwes09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 ++++
 pkgs/by-name/pa/packmol/package.nix | 56 +++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pa/packmol/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef0630bf5779..4bf7cd4b6405 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29039,6 +29039,12 @@
     githubId = 38934577;
     keys = [ { fingerprint = "8F5E 6C1A F909 76CA 7102 917A 8656 58ED 1FE6 1EC3"; } ];
   };
+  Youwes09 = {
+    name = "Youwes Shozikan";
+    email = "yuvi.shen@outlook.com";
+    github = "Youwes09";
+    githubId = 142514207;
+  };
   yrashk = {
     email = "yrashk@gmail.com";
     github = "yrashk";
diff --git a/pkgs/by-name/pa/packmol/package.nix b/pkgs/by-name/pa/packmol/package.nix
new file mode 100644
index 000000000000..38a0d578c9e1
--- /dev/null
+++ b/pkgs/by-name/pa/packmol/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  which,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "packmol";
+  version = "20.15.2";
+
+  src = fetchFromGitHub {
+    owner = "m3g";
+    repo = "packmol";
+    rev = "v${version}";
+    hash = "sha256-insp8OOQCqyzTYAND0SxBSTA2rYWFgNHKHR+Ws5VStE=";
+  };
+
+  nativeBuildInputs = [
+    gfortran
+    which
+  ];
+
+  postPatch = ''
+    patchShebangs configure
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+    ./configure gfortran
+    runHook postConfigure
+  '';
+
+  makeFlags = [ "FC=gfortran" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 packmol -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Packing optimization for molecular dynamics simulations";
+    longDescription = ''
+      Packmol creates initial configurations for molecular dynamics simulations
+      by packing molecules in defined regions of space. The packing guarantees
+      that short range repulsive interactions do not disrupt the simulations.
+    '';
+    homepage = "https://m3g.github.io/packmol/";
+    license = licenses.mit;
+    maintainers = [ Youwes09 ];
+    platforms = platforms.unix;
+    mainProgram = "packmol";
+  };
+}
\ No newline at end of file
