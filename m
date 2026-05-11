From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] rrsync: migrate to by-name
Date: Mon, 11 May 2026 17:15:31 +0000
Message-ID: <519079.patch.61140bb1961e@nixpkgs.nixlore.dev>
In-Reply-To: <519079@nixpkgs.nixlore.dev>
References: <519079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519079/commits/61140bb1961ed610024769eef82061887d599608
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../networking/sync/rsync/rrsync.nix          | 36 -------------------
 pkgs/by-name/rr/rrsync/package.nix            | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 36 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/rsync/rrsync.nix
 create mode 100644 pkgs/by-name/rr/rrsync/package.nix

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
deleted file mode 100644
index 2f5db91370e1..000000000000
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  python3,
-  rsync,
-}:
-
-stdenv.mkDerivation {
-  pname = "rrsync";
-  inherit (rsync) version src;
-
-  buildInputs = [
-    rsync
-    (python3.withPackages (pythonPackages: with pythonPackages; [ braceexpand ]))
-  ];
-  # Skip configure and build phases.
-  # We just want something from the support directory
-  dontConfigure = true;
-  dontBuild = true;
-
-  inherit (rsync) patches;
-
-  postPatch = ''
-    substituteInPlace support/rrsync --replace /usr/bin/rsync ${rsync}/bin/rsync
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp support/rrsync $out/bin
-    chmod a+x $out/bin/rrsync
-  '';
-
-  meta = rsync.meta // {
-    description = "Helper to run rsync-only environments from ssh-logins";
-    mainProgram = "rrsync";
-  };
-}
diff --git a/pkgs/by-name/rr/rrsync/package.nix b/pkgs/by-name/rr/rrsync/package.nix
new file mode 100644
index 000000000000..2f5db91370e1
--- /dev/null
+++ b/pkgs/by-name/rr/rrsync/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  python3,
+  rsync,
+}:
+
+stdenv.mkDerivation {
+  pname = "rrsync";
+  inherit (rsync) version src;
+
+  buildInputs = [
+    rsync
+    (python3.withPackages (pythonPackages: with pythonPackages; [ braceexpand ]))
+  ];
+  # Skip configure and build phases.
+  # We just want something from the support directory
+  dontConfigure = true;
+  dontBuild = true;
+
+  inherit (rsync) patches;
+
+  postPatch = ''
+    substituteInPlace support/rrsync --replace /usr/bin/rsync ${rsync}/bin/rsync
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp support/rrsync $out/bin
+    chmod a+x $out/bin/rrsync
+  '';
+
+  meta = rsync.meta // {
+    description = "Helper to run rsync-only environments from ssh-logins";
+    mainProgram = "rrsync";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb06e3abd304..a6f53ad26684 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9844,7 +9844,6 @@ with pkgs;
   rstudio-server = rstudio.override { server = true; };
 
   rsync = callPackage ../applications/networking/sync/rsync (config.rsync or { });
-  rrsync = callPackage ../applications/networking/sync/rsync/rrsync.nix { };
 
   inherit (callPackages ../applications/radio/rtl-sdr { })
     rtl-sdr-librtlsdr
