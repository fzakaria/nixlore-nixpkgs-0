From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] nsjail: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:21 +0000
Message-ID: <514031.patch.ad43446effbb@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/ad43446effbb1b66352738249ea80c4cf854205e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 78de07daac24..3f7c2cd53dd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2816,10 +2816,6 @@ with pkgs;
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
-  nsjail = callPackage ../tools/security/nsjail {
-    protobuf = protobuf_21;
-  };
-
   # ntfsprogs are merged into ntfs-3g
   ntfsprogs = pkgs.ntfs3g;
 
