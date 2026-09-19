From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsjail: move to by-name
Date: Sat, 19 Sep 2026 13:25:20 +0000
Message-ID: <564920.patch.1657472c7a23@nixpkgs.nixlore.dev>
In-Reply-To: <564920@nixpkgs.nixlore.dev>
References: <564920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564920/commits/1657472c7a23ce6f97965fde5b5507184820a9b1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ns/nsjail/package.nix     | 75 ++++++++++++++++++++++++++
 pkgs/tools/security/nsjail/default.nix | 71 ------------------------
 pkgs/top-level/all-packages.nix        |  4 --
 3 files changed, 75 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ns/nsjail/package.nix
 delete mode 100644 pkgs/tools/security/nsjail/default.nix

diff --git a/pkgs/by-name/ns/nsjail/package.nix b/pkgs/by-name/ns/nsjail/package.nix
new file mode 100644
index 000000000000..4c7a4cb69694
--- /dev/null
+++ b/pkgs/by-name/ns/nsjail/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  bison,
+  flex,
+  libtool,
+  pkg-config,
+  which,
+  libnl,
+  protobuf_21,
+  protobufc,
+  shadow,
+  installShellFiles,
+}:
+
+let
+  protobuf = protobuf_21;
+in
+
+stdenv.mkDerivation rec {
+  pname = "nsjail";
+  version = "3.6";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "nsjail";
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-4fFXPwfPErve5CkVBtjPd1In8eEDby/RhuyW952YW7Y=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    bison
+    flex
+    installShellFiles
+    libtool
+    pkg-config
+    which
+  ];
+  buildInputs = [
+    libnl
+    protobuf
+    protobufc
+  ];
+  enableParallelBuilding = true;
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
+
+  preBuild = ''
+    makeFlagsArray+=(USER_DEFINES='-DNEWUIDMAP_PATH=${shadow}/bin/newuidmap -DNEWGIDMAP_PATH=${shadow}/bin/newgidmap')
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 nsjail "$out/bin/nsjail"
+    installManPage nsjail.1
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Light-weight process isolation tool, making use of Linux namespaces and seccomp-bpf syscall filters";
+    homepage = "https://nsjail.dev/";
+    changelog = "https://github.com/google/nsjail/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      arturcygan
+      bosu
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nsjail";
+  };
+}
diff --git a/pkgs/tools/security/nsjail/default.nix b/pkgs/tools/security/nsjail/default.nix
deleted file mode 100644
index 17abacfe3398..000000000000
--- a/pkgs/tools/security/nsjail/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  bison,
-  flex,
-  libtool,
-  pkg-config,
-  which,
-  libnl,
-  protobuf,
-  protobufc,
-  shadow,
-  installShellFiles,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nsjail";
-  version = "3.6";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "nsjail";
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-4fFXPwfPErve5CkVBtjPd1In8eEDby/RhuyW952YW7Y=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    bison
-    flex
-    installShellFiles
-    libtool
-    pkg-config
-    which
-  ];
-  buildInputs = [
-    libnl
-    protobuf
-    protobufc
-  ];
-  enableParallelBuilding = true;
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
-
-  preBuild = ''
-    makeFlagsArray+=(USER_DEFINES='-DNEWUIDMAP_PATH=${shadow}/bin/newuidmap -DNEWGIDMAP_PATH=${shadow}/bin/newgidmap')
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 nsjail "$out/bin/nsjail"
-    installManPage nsjail.1
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Light-weight process isolation tool, making use of Linux namespaces and seccomp-bpf syscall filters";
-    homepage = "https://nsjail.dev/";
-    changelog = "https://github.com/google/nsjail/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      arturcygan
-      bosu
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "nsjail";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7822c324636a..9802517af4ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2561,10 +2561,6 @@ with pkgs;
 
   pgbadger = perlPackages.callPackage ../tools/misc/pgbadger { };
 
-  nsjail = callPackage ../tools/security/nsjail {
-    protobuf = protobuf_21;
-  };
-
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
