From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] open-vm-tools: move vm-support binary to $out/bin and fix missing tools
Date: Mon, 28 Jul 2025 14:48:59 +0000
Message-ID: <429110.patch.f8218b54bda7@nixpkgs.nixlore.dev>
In-Reply-To: <429110@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110/commits/f8218b54bda70ec1151b766bc2c6165458136625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-vm-tools/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index c4774f371a8f..8cd5040ace23 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -12,6 +12,7 @@
   xercesc,
   icu,
   libdnet,
+  pciutils,
   procps,
   libtirpc,
   rpcsvc-proto,
@@ -111,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "etc/vmware-tools" "''${prefix}/etc/vmware-tools"
     substituteInPlace scripts/Makefile.am \
       --replace-fail "confdir = /etc/vmware-tools" "confdir = ''${prefix}/etc/vmware-tools" \
-      --replace-fail "/usr/bin" "''${prefix}/usr/bin"
+      --replace-fail "/usr/bin" "''${prefix}/bin"
     substituteInPlace services/vmtoolsd/Makefile.am \
       --replace-fail "etc/vmware-tools" "''${prefix}/etc/vmware-tools" \
       --replace-fail "\$(PAM_PREFIX)" "''${prefix}/\$(PAM_PREFIX)"
@@ -131,6 +132,12 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace vmhgfs-fuse/config.c \
       --replace-fail "/bin/fusermount3" "${fuse3}/bin/fusermount3"
 
+    # do not break the PATHs set by makeWrapper, sudo resets PATH anyway.
+    substituteInPlace scripts/common/vm-support \
+      --replace-fail "export PATH=/bin:/sbin:/usr/bin:/usr/sbin" "" \
+      --replace-fail ". /etc/profile" ":" \
+      --replace-fail "/sbin/lsmod" "lsmod"
+
     substituteInPlace services/plugins/vix/foundryToolsDaemon.c \
      --replace-fail "/usr/bin/vmhgfs-fuse" "${placeholder "out"}/bin/vmhgfs-fuse" \
      --replace-fail "/bin/mount" "${util-linux}/bin/mount"
@@ -158,6 +165,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
+    wrapProgram "$out/bin/vm-support" \
+      --prefix PATH ':' "${
+        makeBinPath [
+          iproute2
+          pciutils # for lspci
+          systemd
+          which
+        ]
+      }"
+
     wrapProgram "$out/etc/vmware-tools/scripts/vmware/network" \
       --prefix PATH ':' "${
         makeBinPath [
@@ -167,7 +184,6 @@ stdenv.mkDerivation (finalAttrs: {
           which
         ]
       }"
-
   '';
 
   meta = {
