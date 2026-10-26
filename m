From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] virtualbox: fix VBoxVolInfo under hardening
Date: Mon, 26 Oct 2026 13:10:37 +0000
Message-ID: <579213.patch.c95284a5b144@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213/commits/c95284a5b144c774d8f84197c7de01676850dcf7
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtualbox/hardened.patch | 13 +++++++++++++
 pkgs/by-name/vi/virtualbox/package.nix    |  7 +++++++
 2 files changed, 20 insertions(+)

diff --git a/pkgs/by-name/vi/virtualbox/hardened.patch b/pkgs/by-name/vi/virtualbox/hardened.patch
index eb53e0d1421e..3dc45ea9bf71 100644
--- a/pkgs/by-name/vi/virtualbox/hardened.patch
+++ b/pkgs/by-name/vi/virtualbox/hardened.patch
@@ -179,3 +179,16 @@ index f9d1ecf..042e599 100644
  
  RTR3DECL(const char *) RTProcShortName(void)
  {
+diff --git a/src/VBox/Main/src-server/linux/PerformanceLinux.cpp b/src/VBox/Main/src-server/linux/PerformanceLinux.cpp
+index cc33777..c436d70 100644
+--- a/src/VBox/Main/src-server/linux/PerformanceLinux.cpp
++++ b/src/VBox/Main/src-server/linux/PerformanceLinux.cpp
+@@ -529,7 +529,7 @@ void CollectorLinux::addVolumeDependencies(const char *pcszVolume, DiskList& lis
+     static const char s_szSlashExeNameSpace[] = "/" VBOXVOLINFO_EXE_NAME " ";
+     size_t const cchVolume = strlen(pcszVolume);
+     char szVolInfo[RTPATH_MAX];
+-    int vrc = RTPathAppPrivateArch(szVolInfo, sizeof(szVolInfo) - sizeof(s_szSlashExeNameSpace) - cchVolume);
++    int vrc = RTPathSuidDir(szVolInfo, sizeof(szVolInfo) - sizeof(s_szSlashExeNameSpace) - cchVolume);
+     if (RT_FAILURE(vrc))
+     {
+         LogRel(("VolInfo: Failed to get program path, vrc=%Rrc\n", vrc));
diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index 4b5941c8b456..cffc26f1bcc4 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -391,6 +391,13 @@ let
       '';
 
     postFixup = optionalString stdenv_32bit.hostPlatform.isLinux ''
+      # VBoxVolInfo dlopens libdevmapper via RTLdrLoadSystem in VBoxRT.
+      # VBOX_WITH_RUNPATH replaces the RPATH normally provided for buildInputs,
+      # so add the library path back to VBoxRT.
+      if [ -e "$out/libexec/virtualbox/VBoxVolInfo" ]; then
+        patchelf --add-rpath "${lib.makeLibraryPath [ lvm2 ]}" "$out/libexec/virtualbox/VBoxRT.so"
+      fi
+
       # VBoxDxVk loads Vulkan dynamically; add its path after RPATH shrinking.
       patchelf --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]} \
         "$out/libexec/virtualbox/VBoxDxVk.so"
