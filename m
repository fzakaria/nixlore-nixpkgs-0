From: "Conor Knowles" <dev@conorknowles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] efitools: patch make output parameter name
Date: Tue, 28 Apr 2026 22:39:59 +0000
Message-ID: <514574.patch.8fb1185aa6b0@nixpkgs.nixlore.dev>
In-Reply-To: <514574@nixpkgs.nixlore.dev>
References: <514574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514574/commits/8fb1185aa6b0b061a1e68b702cc4e4976fc45134
X-GitHub-Login: ConorHK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch the Make.rules to use --output-target instead of --target

https://bugs.debian.org/1122408
---
 .../ef/efitools/objcopy-output-target.patch       | 15 +++++++++++++++
 pkgs/by-name/ef/efitools/package.nix              |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ef/efitools/objcopy-output-target.patch

diff --git a/pkgs/by-name/ef/efitools/objcopy-output-target.patch b/pkgs/by-name/ef/efitools/objcopy-output-target.patch
new file mode 100644
index 000000000000..66b36d64ef15
--- /dev/null
+++ b/pkgs/by-name/ef/efitools/objcopy-output-target.patch
@@ -0,0 +1,15 @@
+Use --output-target instead of --target in objcopy invocation.
+Newer binutils dropped support for --target as an output format specifier.
+
+Bug-Debian: https://bugs.debian.org/1122408
+--- a/Make.rules
++++ b/Make.rules
+@@ -26,7 +26,7 @@
+ LDSCRIPT	= elf_$(ARCH)_efi.lds
+ LDFLAGS		+= -shared -Bsymbolic $(CRTOBJS) -L $(CRTPATH) -L /usr/lib -L /usr/lib64 -T $(LDSCRIPT)
+ LOADLIBES	= -lefi -lgnuefi $(shell $(CC) $(ARCH3264) -print-libgcc-file-name)
+-FORMAT		= --target=efi-app-$(ARCH)
++FORMAT		= --output-target=efi-app-$(ARCH)
+ OBJCOPY		= objcopy
+ MYGUID		= 11111111-2222-3333-4444-123456789abc
+ INSTALL		= install
diff --git a/pkgs/by-name/ef/efitools/package.nix b/pkgs/by-name/ef/efitools/package.nix
index 89c451277b8e..89787fdb0bee 100644
--- a/pkgs/by-name/ef/efitools/package.nix
+++ b/pkgs/by-name/ef/efitools/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fix build with gcc15
     ./remove-redundant-bool.patch
+
+    # https://bugs.debian.org/1122408
+    ./objcopy-output-target.patch
   ];
 
   postPatch = ''
