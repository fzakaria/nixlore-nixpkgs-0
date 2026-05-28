From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] linuxHeaders: 6.18.7 -> 7.0
Date: Thu, 28 May 2026 15:48:12 +0000
Message-ID: <525245.patch.0d82881a6ad2@nixpkgs.nixlore.dev>
In-Reply-To: <525245@nixpkgs.nixlore.dev>
References: <525245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525245/commits/0d82881a6ad2273e718af745cabbcdfe4f7121a0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix     | 4 ++--
 pkgs/os-specific/linux/kernel-headers/no-relocs.patch | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 7a7531738fae..e2ea04864000 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -152,13 +152,13 @@ in
 
   linuxHeaders =
     let
-      version = "6.18.7";
+      version = "7.0";
     in
     makeLinuxHeaders {
       inherit version;
       src = fetchurl {
         url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
-        hash = "sha256-tyak0Vz5rgYhm1bYeCB3bjTYn7wTflX7VKm5wwFbjx4=";
+        hash = "sha256-u39tgLOHx1e30Uu5MCj8uQ95PFwNNnc27oFaEAs4kfA=";
       };
       patches = [
         ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
diff --git a/pkgs/os-specific/linux/kernel-headers/no-relocs.patch b/pkgs/os-specific/linux/kernel-headers/no-relocs.patch
index 32c88224b867..a4e794cf3b26 100644
--- a/pkgs/os-specific/linux/kernel-headers/no-relocs.patch
+++ b/pkgs/os-specific/linux/kernel-headers/no-relocs.patch
@@ -2,6 +2,6 @@
 +++ b/arch/x86/Makefile
 @@ -231,3 +231,3 @@ endif
  archscripts: scripts_basic
--	$(Q)$(MAKE) $(build)=arch/x86/tools relocs
-+	$(Q)$(MAKE) $(build)=arch/x86/tools
+-	$(Q)$(MAKE) $(build)=arch/x86/tools relocs vdso2c
++	$(Q)$(MAKE) $(build)=arch/x86/tools vdso2c
  
