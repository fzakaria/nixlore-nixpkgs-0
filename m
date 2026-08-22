From: "Ravi Arnan" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima: find virtiofsd for `mountType: virtiofs` on Linux
Date: Sat, 22 Aug 2026 04:16:25 +0000
Message-ID: <555286.patch.bf7e4e7ee0b0@nixpkgs.nixlore.dev>
In-Reply-To: <555286@nixpkgs.nixlore.dev>
References: <555286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555286/commits/bf7e4e7ee0b0c6c0b8b72520680adba86a2a01d2
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lima does not look for virtiofsd on PATH. It resolves qemu-system-* through
PATH, walks up to that prefix, and scans <prefix>/share/qemu/vhost-user/*.json
for a vhost-user backend whose type is "fs". Our virtiofsd package installs
exactly that descriptor, rewritten to point at its own $out/bin/virtiofsd, but
it lands under the virtiofsd prefix while limactl's wrapper only puts qemu on
PATH. The two prefixes never meet, so instance start fails with "failed to
locate virtiofsd" no matter how virtiofsd is installed.

Wrap limactl with a symlinkJoin of qemu and virtiofsd, so the descriptor sits
under the prefix lima already scans. The descriptor still names virtiofsd's own
store path, so the join serves discovery only.

Linux only: virtiofsd is platforms = linux, and on Darwin lima implements
virtiofs through Virtualization.framework.

Fixes #555161

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/li/lima/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index c998ae4731b6..a1b635d5270c 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -5,6 +5,8 @@
   callPackage,
   installShellFiles,
   qemu,
+  symlinkJoin,
+  virtiofsd,
   darwin,
   makeWrapper,
   nix-update-script,
@@ -22,6 +24,22 @@
 
 let
   source = callPackage ./source.nix { };
+
+  # lima looks for virtiofsd through QEMU's vhost-user descriptor directory
+  # (<qemu-prefix>/share/qemu/vhost-user), which it derives from the path of the
+  # qemu-system-* binary it resolved. virtiofsd therefore has to share a prefix
+  # with qemu, or `mountType: virtiofs` fails with "failed to locate virtiofsd".
+  qemuWithVirtiofsd =
+    if stdenv.hostPlatform.isLinux then
+      symlinkJoin {
+        name = "qemu-with-virtiofsd";
+        paths = [
+          qemu
+          virtiofsd
+        ];
+      }
+    else
+      qemu;
 in
 buildGoModule (finalAttrs: {
   pname = "lima" + lib.optionalString withAdditionalGuestAgents "-full";
@@ -69,7 +87,7 @@ buildGoModule (finalAttrs: {
     mkdir -p $out
     cp -r _output/* $out
     wrapProgram $out/bin/limactl \
-      --prefix PATH : ${lib.makeBinPath [ qemu ]}
+      --prefix PATH : ${lib.makeBinPath [ qemuWithVirtiofsd ]}
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd limactl \
