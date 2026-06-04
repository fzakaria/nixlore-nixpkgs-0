From: "Eric Lesiuta" <elesiuta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picosnitch: 1.0.3 -> 2.1.1
Date: Thu, 04 Jun 2026 05:28:26 +0000
Message-ID: <527851.patch.4a1f76fd7d21@nixpkgs.nixlore.dev>
In-Reply-To: <527851@nixpkgs.nixlore.dev>
References: <527851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527851/commits/4a1f76fd7d2121060c7a28f8bbac711f81e69e9e
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picosnitch/package.nix | 72 +++++++++++++++++++-------
 1 file changed, 52 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pi/picosnitch/package.nix b/pkgs/by-name/pi/picosnitch/package.nix
index a5c32caa7772..1335d0b2a011 100644
--- a/pkgs/by-name/pi/picosnitch/package.nix
+++ b/pkgs/by-name/pi/picosnitch/package.nix
@@ -1,48 +1,80 @@
 {
   lib,
+  stdenv,
   python3,
   fetchPypi,
-  bcc,
+  llvmPackages,
+  libbpf,
+  libnotify,
+  makeWrapper,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "picosnitch";
-  version = "1.0.3";
-  format = "setuptools";
+  version = "2.1.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "78285e91b5c4d8e07529a34a7c3fe606acb6f950ee3cc78bb6c346bc2195b68a";
+    sha256 = "1d13fc48280f6a355bcb155d193f93817c1225475ee9670846a56cbd39e2014d";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    setuptools
-    bcc
-    psutil
-    dbus-python
-    requests
-    pandas
-    plotly
-    dash
-    geoip2
+  build-system = with python3.pkgs; [ hatchling ];
+
+  nativeBuildInputs = [
+    # Unwrapped clang/llvm: cc-wrapper injects flags (hardening,
+    # --gcc-toolchain, fortify) that `clang -target bpf` rejects under -Werror.
+    llvmPackages.clang-unwrapped
+    llvmPackages.llvm
+    makeWrapper
   ];
 
-  postInstall = ''
-    substituteInPlace $out/${python3.sitePackages}/picosnitch.py --replace '/run/picosnitch.pid' '/run/picosnitch/picosnitch.pid'
+  buildInputs = [ libbpf ];
+
+  # The sdist ships vendored vmlinux_{x86,arm64}.h, so the BPF compile is
+  # fully offline. Pre-build the .bpf.o here with an explicit libbpf include
+  # path; the hatch build hook sees the existing .o (newer than the .c) and
+  # reuses it instead of invoking clang itself.
+  preBuild = ''
+    bpfTargetArch=${if stdenv.hostPlatform.isAarch64 then "arm64" else "x86"}
+    cp src/picosnitch/bpf/vmlinux_$bpfTargetArch.h src/picosnitch/bpf/vmlinux.h
+    clang -g -O2 -target bpf -D__TARGET_ARCH_$bpfTargetArch \
+      -Wall -Werror -Wno-missing-declarations \
+      -I${lib.getDev libbpf}/include \
+      -Isrc/picosnitch/bpf \
+      -c src/picosnitch/bpf/picosnitch.bpf.c \
+      -o src/picosnitch/bpf/picosnitch.bpf.o
+    llvm-strip -g src/picosnitch/bpf/picosnitch.bpf.o || true
   '';
 
+  # The build hook keys the wheel platform tag and BPF target arch off this var.
+  env.PICOSNITCH_BPF_TARGET_ARCH =
+    if stdenv.hostPlatform.isAarch64 then
+      "aarch64"
+    else if stdenv.hostPlatform.isx86_64 then
+      "x86_64"
+    else
+      throw "picosnitch: unsupported platform ${stdenv.hostPlatform.system}";
+
   pythonImportsCheck = [ "picosnitch" ];
 
+  # picosnitch loads libbpf via ctypes and shells out to `notify-send`.
+  postFixup = ''
+    wrapProgram $out/bin/picosnitch \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libbpf ]} \
+      --prefix PATH : ${lib.makeBinPath [ libnotify ]}
+  '';
+
   meta = {
-    description = "Monitor network traffic per executable with hashing";
+    description = "Monitor network traffic per executable using BPF";
     mainProgram = "picosnitch";
     homepage = "https://github.com/elesiuta/picosnitch";
     changelog = "https://github.com/elesiuta/picosnitch/releases";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.elesiuta ];
-    platforms = lib.platforms.linux;
-    knownVulnerabilities = [
-      "Allows an unprivileged user to write to arbitrary files as root; see https://github.com/elesiuta/picosnitch/issues/40"
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
     ];
   };
 }
