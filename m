From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8188eus-aircrack: install module via Kbuild Assisted-by: DuckDuckGo AI Chat <ChatGPT gpt-6-luna>
Date: Tue, 10 Nov 2026 16:23:04 +0000
Message-ID: <586225.patch.bdf3e5d37df1@nixpkgs.nixlore.dev>
In-Reply-To: <586225@nixpkgs.nixlore.dev>
References: <586225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586225/commits/bdf3e5d37df1229697eb5d4fbbac72623190a18d
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/rtl8188eus-aircrack/default.nix       | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
index 0337cfacb5b7..55ed5d1d9d70 100644
--- a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
+++ b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   kernel,
   bc,
+  kernelModuleMakeFlags,
 }:
-
 stdenv.mkDerivation {
   pname = "rtl8188eus-aircrack";
   version = "${kernel.version}-unstable-2026-10-23";
@@ -21,19 +21,22 @@ stdenv.mkDerivation {
     substituteInPlace ./Makefile \
       --replace-fail /lib/modules/ "${kernel.dev}/lib/modules/" \
       --replace-fail /sbin/depmod \# \
-      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+      --replace-fail 'install -p -m 644 $(MODULE_NAME).ko  $(MODDESTDIR)' \
+        '$(MAKE) -C $(KSRC) M=$(shell pwd) modules_install'
   '';
 
-  hardeningDisable = [ "pic" ];
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=$(out)"
+    "INSTALL_MOD_DIR=kernel/net/wireless"
+    "INSTALL_MOD_STRIP=1"
+    "DEPMOD=true"
+  ];
 
+  hardeningDisable = [ "pic" ];
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
 
-  preInstall = ''
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
-  '';
-
   passthru.updateScript = ./update.sh;
 
   meta = {
