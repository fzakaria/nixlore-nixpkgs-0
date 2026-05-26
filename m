From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshx{,-server}: migrate to by-name
Date: Tue, 26 May 2026 19:34:40 +0000
Message-ID: <524558.patch.1d55ca8177e8@nixpkgs.nixlore.dev>
In-Reply-To: <524558@nixpkgs.nixlore.dev>
References: <524558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524558/commits/1d55ca8177e87b43f88dd71fdf7ecbb78355c96c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshx-server/package.nix | 67 +++++++++++++++++++
 pkgs/by-name/ss/sshx/package.nix        | 40 +++++++++++
 pkgs/tools/misc/sshx/default.nix        | 89 -------------------------
 pkgs/top-level/all-packages.nix         |  5 --
 4 files changed, 107 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/ss/sshx-server/package.nix
 create mode 100644 pkgs/by-name/ss/sshx/package.nix
 delete mode 100644 pkgs/tools/misc/sshx/default.nix

diff --git a/pkgs/by-name/ss/sshx-server/package.nix b/pkgs/by-name/ss/sshx-server/package.nix
new file mode 100644
index 000000000000..84c169810ac4
--- /dev/null
+++ b/pkgs/by-name/ss/sshx-server/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+  buildNpmPackage,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sshx-server";
+  version = "0.4.1";
+
+  cargoHash = "sha256-QftBUGDQvCSHoOBLnEzNOe1dMTpVTvMDXNp5qZr0C2M=";
+
+  src = fetchFromGitHub {
+    owner = "ekzhang";
+    repo = "sshx";
+    tag = "v${version}";
+    hash = "sha256-+IHV+dJb/j1/tmdqDXo6bqhvj3nBQ7i4AsUeHFA3+NU=";
+  };
+
+  nativeBuildInputs = [ protobuf ];
+
+  cargoBuildFlags = [
+    "--package"
+    "sshx-server"
+  ];
+
+  cargoTestFlags = cargoBuildFlags;
+
+  postPatch = ''
+    substituteInPlace crates/sshx-server/src/web.rs \
+      --replace-fail 'ServeDir::new("build")' 'ServeDir::new("${passthru.web.outPath}")' \
+      --replace-fail 'ServeFile::new("build/spa.html")' 'ServeFile::new("${passthru.web.outPath}/spa.html")'
+  '';
+
+  passthru.web = buildNpmPackage {
+    pname = "sshx-web";
+
+    inherit
+      version
+      src
+      ;
+
+    postPatch = ''
+      substituteInPlace vite.config.ts \
+        --replace-fail 'execSync("git rev-parse --short HEAD").toString().trim()' '"${src.rev}"'
+    '';
+
+    npmDepsHash = "sha256-QdgNtQMjK229QzB5LbCry1hKVPon8IWUnj+v5L7ydfI=";
+
+    installPhase = ''
+      cp -r build $out
+    '';
+  };
+
+  meta = {
+    description = "Fast, collaborative live terminal sharing over the web";
+    homepage = "https://github.com/ekzhang/sshx";
+    changelog = "https://github.com/ekzhang/sshx/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pinpox
+    ];
+    mainProgram = "sshx-server";
+  };
+}
diff --git a/pkgs/by-name/ss/sshx/package.nix b/pkgs/by-name/ss/sshx/package.nix
new file mode 100644
index 000000000000..4d60c1a2065e
--- /dev/null
+++ b/pkgs/by-name/ss/sshx/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sshx";
+  version = "0.4.1";
+
+  cargoHash = "sha256-QftBUGDQvCSHoOBLnEzNOe1dMTpVTvMDXNp5qZr0C2M=";
+
+  src = fetchFromGitHub {
+    owner = "ekzhang";
+    repo = "sshx";
+    tag = "v${version}";
+    hash = "sha256-+IHV+dJb/j1/tmdqDXo6bqhvj3nBQ7i4AsUeHFA3+NU=";
+  };
+
+  nativeBuildInputs = [ protobuf ];
+
+  cargoBuildFlags = [
+    "--package"
+    "sshx"
+  ];
+
+  cargoTestFlags = cargoBuildFlags;
+
+  meta = {
+    description = "Fast, collaborative live terminal sharing over the web";
+    homepage = "https://github.com/ekzhang/sshx";
+    changelog = "https://github.com/ekzhang/sshx/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      pinpox
+    ];
+    mainProgram = "sshx";
+  };
+}
diff --git a/pkgs/tools/misc/sshx/default.nix b/pkgs/tools/misc/sshx/default.nix
deleted file mode 100644
index d4f9d81751df..000000000000
--- a/pkgs/tools/misc/sshx/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  callPackage,
-  rustPlatform,
-  fetchFromGitHub,
-  protobuf,
-  buildNpmPackage,
-}:
-let
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "ekzhang";
-    repo = "sshx";
-    tag = "v${version}";
-    hash = "sha256-+IHV+dJb/j1/tmdqDXo6bqhvj3nBQ7i4AsUeHFA3+NU=";
-  };
-
-  mkSshxPackage =
-    { pname, cargoHash, ... }@args:
-    rustPlatform.buildRustPackage (
-      rec {
-        inherit
-          pname
-          version
-          src
-          cargoHash
-          ;
-
-        nativeBuildInputs = [ protobuf ];
-
-        cargoBuildFlags = [
-          "--package"
-          pname
-        ];
-
-        cargoTestFlags = cargoBuildFlags;
-
-        meta = {
-          description = "Fast, collaborative live terminal sharing over the web";
-          homepage = "https://github.com/ekzhang/sshx";
-          changelog = "https://github.com/ekzhang/sshx/releases/tag/v${version}";
-          license = lib.licenses.mit;
-          maintainers = with lib.maintainers; [
-            pinpox
-          ];
-          mainProgram = pname;
-        };
-      }
-      // args
-    );
-in
-{
-  sshx = mkSshxPackage {
-    pname = "sshx";
-    cargoHash = "sha256-QftBUGDQvCSHoOBLnEzNOe1dMTpVTvMDXNp5qZr0C2M=";
-  };
-
-  sshx-server = mkSshxPackage rec {
-    pname = "sshx-server";
-    cargoHash = "sha256-QftBUGDQvCSHoOBLnEzNOe1dMTpVTvMDXNp5qZr0C2M=";
-
-    postPatch = ''
-      substituteInPlace crates/sshx-server/src/web.rs \
-        --replace-fail 'ServeDir::new("build")' 'ServeDir::new("${passthru.web.outPath}")' \
-        --replace-fail 'ServeFile::new("build/spa.html")' 'ServeFile::new("${passthru.web.outPath}/spa.html")'
-    '';
-
-    passthru.web = buildNpmPackage {
-      pname = "sshx-web";
-
-      inherit
-        version
-        src
-        ;
-
-      postPatch = ''
-        substituteInPlace vite.config.ts \
-          --replace-fail 'execSync("git rev-parse --short HEAD").toString().trim()' '"${src.rev}"'
-      '';
-
-      npmDepsHash = "sha256-QdgNtQMjK229QzB5LbCry1hKVPon8IWUnj+v5L7ydfI=";
-
-      installPhase = ''
-        cp -r build $out
-      '';
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a7918d215f..333448060ec0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3256,11 +3256,6 @@ with pkgs;
 
   sshfs = sshfs-fuse; # added 2017-08-14
 
-  inherit (callPackages ../tools/misc/sshx { })
-    sshx
-    sshx-server
-    ;
-
   strip-nondeterminism = perlPackages.strip-nondeterminism;
 
   subsurface = libsForQt5.callPackage ../applications/misc/subsurface { };
