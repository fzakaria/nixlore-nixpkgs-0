From: "Red_M" <git@red-m.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] monado: link runtime manifest for CPU architecture
Date: Mon, 22 Dec 2025 12:06:46 +0000
Message-ID: <473267.patch.dd173a4c8f3b@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267/commits/dd173a4c8f3b731e18d6b51989cffd6a98f92cc6
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To support multi-arch environments (i.e. running i686 OpenXR
applications on x86_64) we need to provide one manifest for each
supported architecture.

To facilitate this, we create a symlink here containing the CPU
architecture in the filename, as specified by the OpenXR
specification.

By using symlinkJoin on multiple Monado packages we can combine these
and install them on a NixOS system.

Using `stdenv.hostPlatform.parsed.cpu.name` for the systems supported by
this package works well enough today. In the future we might need to map
systems to OpenXR architecture names when adding additional platforms.

See https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monado/package.nix | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index f2a71491b690..cc7ed5228c2b 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -195,6 +195,16 @@ stdenv.mkDerivation (finalAttrs: {
         export XDG_CONFIG_DIRS=@out@/etc/xdg''${XDG_CONFIG_DIRS:+:''${XDG_CONFIG_DIRS}}
       '';
 
+  # It happens to be that stdenv.hostPlatform.parsed.cpu.name contains the
+  # right architecturen ames for the systems we support
+  # See https://registry.khronos.org/OpenXR/specs/1.1/loader.html#architecture-identifiers
+  postInstall = ''
+    ln -s "$out/share/openxr/1/openxr_monado.json" "$out/share/openxr/1/openxr_monado.${stdenv.hostPlatform.parsed.cpu.name}.json"
+  '';
+
+  # The symlink created above has to point to the absolute store path, as multi-arch builds may be symlinkJoin-ed
+  dontRewriteSymlinks = true;
+
   passthru = {
     updateScript = nix-update-script { };
     tests.basic-service = nixosTests.monado;
@@ -205,7 +215,25 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://monado.freedesktop.org/";
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ Scrumplex ];
-    platforms = lib.platforms.linux;
     mainProgram = "monado-cli";
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "aarch64-linux"
+      "armv7a-vfp-linux"
+      "armv5te-linux"
+      "mips64-linux"
+      "mips-linux"
+      "ppc64-linux"
+      "ppc64el-linux"
+      "s390x-linux"
+      "hppa-linux"
+      "alpha-linux"
+      "ia64-linux"
+      "m68k-linux"
+      "riscv64-linux"
+      "sparc64-linux"
+      "loongarch64-linux"
+    ];
   };
 })
