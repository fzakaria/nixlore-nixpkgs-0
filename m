From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbpf: move to by-name
Date: Tue, 06 Oct 2026 05:30:40 +0000
Message-ID: <570771.patch.5569fc2e3b70@nixpkgs.nixlore.dev>
In-Reply-To: <570771@nixpkgs.nixlore.dev>
References: <570771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570771/commits/5569fc2e3b70ac4ddabe01676082e2bf4565e1c6
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbpf/package.nix        | 76 +++++++++++++++++++++++
 pkgs/os-specific/linux/libbpf/default.nix | 76 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 76 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/li/libbpf/package.nix
 delete mode 100644 pkgs/os-specific/linux/libbpf/default.nix

diff --git a/pkgs/by-name/li/libbpf/package.nix b/pkgs/by-name/li/libbpf/package.nix
new file mode 100644
index 000000000000..6e6d4756f8b4
--- /dev/null
+++ b/pkgs/by-name/li/libbpf/package.nix
@@ -0,0 +1,76 @@
+{
+  fetchFromGitHub,
+  elfutils,
+  pkg-config,
+  stdenv,
+  zlib,
+  lib,
+
+  # for passthru.tests
+  knot-dns,
+  nixosTests,
+  systemd,
+  tracee,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libbpf";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libbpf";
+    repo = "libbpf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8zUtva+sg88CVyOp7LK3uDLZdggDZkd75LbS6x6BkV0=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    elfutils
+    zlib
+  ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+  makeFlags = [
+    "PREFIX=$(out)"
+    "--directory=src"
+  ];
+
+  passthru.tests = {
+    inherit knot-dns tracee;
+    bpf = nixosTests.bpf;
+    systemd = systemd.override { withLibBPF = true; };
+  };
+
+  postInstall = ''
+    # install linux's libbpf-compatible linux/btf.h
+    install -Dm444 include/uapi/linux/*.h -t $out/include/linux
+  '';
+
+  # FIXME: Multi-output requires some fixes to the way the pkg-config file is
+  # constructed (it gets put in $out instead of $dev for some reason, with
+  # improper paths embedded). Don't enable it for now.
+
+  # outputs = [ "out" "dev" ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Library for loading eBPF programs and reading and manipulating eBPF objects from user-space";
+    homepage = "https://github.com/libbpf/libbpf";
+    license = with lib.licenses; [
+      lgpl21 # or
+      bsd2
+    ];
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      vcunat
+      saschagrunert
+      martinetd
+    ];
+    platforms = lib.platforms.linux;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libbpf_project" finalAttrs.version;
+  };
+})
diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
deleted file mode 100644
index 6e6d4756f8b4..000000000000
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  fetchFromGitHub,
-  elfutils,
-  pkg-config,
-  stdenv,
-  zlib,
-  lib,
-
-  # for passthru.tests
-  knot-dns,
-  nixosTests,
-  systemd,
-  tracee,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libbpf";
-  version = "1.8.0";
-
-  src = fetchFromGitHub {
-    owner = "libbpf";
-    repo = "libbpf";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8zUtva+sg88CVyOp7LK3uDLZdggDZkd75LbS6x6BkV0=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    elfutils
-    zlib
-  ];
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-  makeFlags = [
-    "PREFIX=$(out)"
-    "--directory=src"
-  ];
-
-  passthru.tests = {
-    inherit knot-dns tracee;
-    bpf = nixosTests.bpf;
-    systemd = systemd.override { withLibBPF = true; };
-  };
-
-  postInstall = ''
-    # install linux's libbpf-compatible linux/btf.h
-    install -Dm444 include/uapi/linux/*.h -t $out/include/linux
-  '';
-
-  # FIXME: Multi-output requires some fixes to the way the pkg-config file is
-  # constructed (it gets put in $out instead of $dev for some reason, with
-  # improper paths embedded). Don't enable it for now.
-
-  # outputs = [ "out" "dev" ];
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Library for loading eBPF programs and reading and manipulating eBPF objects from user-space";
-    homepage = "https://github.com/libbpf/libbpf";
-    license = with lib.licenses; [
-      lgpl21 # or
-      bsd2
-    ];
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      vcunat
-      saschagrunert
-      martinetd
-    ];
-    platforms = lib.platforms.linux;
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libbpf_project" finalAttrs.version;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d2fa3ddb7a4..ebdc6be0480c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4892,8 +4892,6 @@ with pkgs;
       {
       };
 
-  libbpf = callPackage ../os-specific/linux/libbpf { };
-
   bundlewrap = with python3.pkgs; toPythonApplication bundlewrap;
 
   # Wrapper that works as gcc or g++
