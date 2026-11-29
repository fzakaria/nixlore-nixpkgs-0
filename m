From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages.rebuildImage: Override KBUILD_IMAGE for riscv
Date: Sun, 29 Nov 2026 01:16:07 +0000
Message-ID: <594828.patch.d6918403a8ad@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828/commits/d6918403a8ad4062b73f3fe0f149271b2a68a495
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See kernel's installFlags for why we're overriding this. Overriding
again here because target is different.
---
 pkgs/os-specific/linux/kernel/rebuild-image.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/rebuild-image.nix b/pkgs/os-specific/linux/kernel/rebuild-image.nix
index e5e867ee0bcc..2c484c67b422 100644
--- a/pkgs/os-specific/linux/kernel/rebuild-image.nix
+++ b/pkgs/os-specific/linux/kernel/rebuild-image.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation {
     __structuredAttrs
     enableParallelBuilding
     hardeningDisable
-    installFlags
     depsBuildBuild
     nativeBuildInputs
     makeFlags
@@ -43,6 +42,14 @@ stdenv.mkDerivation {
     "MAKE=$(MAKE_COMMAND) --assume-old=vmlinux${lib.optionalString stdenv.hostPlatform.isx86 " --assume-old=vmlinux.unstripped"}"
   ];
 
+  installFlags =
+    kernel.installFlags
+    ++ lib.optionals stdenv.hostPlatform.isRiscV [
+      # See KBUILD_IMAGE override in ./build.nix for why.
+      # Set again because target might be different.
+      "KBUILD_IMAGE=arch/riscv/boot/${target}"
+    ];
+
   installTargets = [ (kernel.installTargetFor target) ];
 
   moduleCertificates =
