From: "Reylak" <ANGULO18112008@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] packaged sglauncher (simple gtk launcher
Date: Wed, 15 Oct 2025 13:18:44 +0000
Message-ID: <452256.patch.fb1dad0189db@nixpkgs.nixlore.dev>
In-Reply-To: <452256@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256/commits/fb1dad0189db2f82b7467b08463f252f6656aefc
X-GitHub-Login: Reylak-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  8 ++++-
 pkgs/by-name/sg/sgde/default.nix            |  7 +++++
 pkgs/by-name/sg/sgde/sglauncher/package.nix | 33 +++++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sg/sgde/default.nix
 create mode 100644 pkgs/by-name/sg/sgde/sglauncher/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f15582a8b47c..848bb503eca2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8,7 +8,7 @@
      githubId = your-github-id;
 
      # Optional
-     email = "address@example.org";
+
      matrix = "@user:example.org";
      keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
@@ -29107,5 +29107,11 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
+  reylak = {
+    name = "El Reylak";
+    github = "Reylak-dev";
+    githubId = 178049808;
+  };
+
   # keep-sorted end
 }
diff --git a/pkgs/by-name/sg/sgde/default.nix b/pkgs/by-name/sg/sgde/default.nix
new file mode 100644
index 000000000000..e1a5e733ffd6
--- /dev/null
+++ b/pkgs/by-name/sg/sgde/default.nix
@@ -0,0 +1,7 @@
+let
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
+  pkgs = import nixpkgs { config = {}; overlays = []; };
+in
+{
+  sglauncher = pkgs.callPackage ./sglauncher/package.nix { };
+}
diff --git a/pkgs/by-name/sg/sgde/sglauncher/package.nix b/pkgs/by-name/sg/sgde/sglauncher/package.nix
new file mode 100644
index 000000000000..5d5a002eb3cf
--- /dev/null
+++ b/pkgs/by-name/sg/sgde/sglauncher/package.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit, pkgs, }:
+
+let
+  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
+
+  pkgs = import nixpkgs { config = {}; overlays = []; };
+in
+
+stdenv.mkDerivation {
+  pname = "sglauncher";
+  version = "1.0";
+  src = fetchgit {
+    url = "https://codeberg.org/ItsZariep/SGLauncher";
+    hash = "sha256-NEAEqH4r7GG8f41ysbmGEyiWPYrc792rTlmMBp2csmw=";
+  };
+
+  nativeBuildInputs = [ pkgs.pkg-config ];
+  buildInputs = [ pkgs.gtk3 ];
+
+  buildPhase = ''
+    cd ./src
+    ${pkgs.gnumake}/bin/make sglauncher SHELL=${pkgs.bash}/bin/bash
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp sglauncher $out/bin
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Simple GTK Launcher";
+    license = licenses.gpl3Only;
+  };
+}
