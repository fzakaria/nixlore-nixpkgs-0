From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: fix the build (add ` -Wno-error=deprecated-declarations`)
Date: Sun, 02 Nov 2025 06:54:39 +0000
Message-ID: <457724.patch.e1ea426e08f6@nixpkgs.nixlore.dev>
In-Reply-To: <457724@nixpkgs.nixlore.dev>
References: <457724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457724/commits/e1ea426e08f675bbb2bcc3f0d33afc565a209480
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build in `master` fails as
https://hydra.nixos.org/build/310775159:

    /build/warzone2100/lib/ivis_opengl/gfx_api_vk.cpp:5286:38:
      error: 'constexpr vk::DeviceCreateInfo& vk::DeviceCreateInfo::setEnabledLayerCount(uint32_t)' is deprecated: ignored [-Werror=deprecated-declarations]

Deprecation warnings should be tracked and fixed upstream, not downstream.
---
 pkgs/by-name/wa/warzone2100/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 3b5f437983cd..6807d4170726 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -96,6 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
                       --replace "which %s" "${which}/bin/which %s"
   '';
 
+  # The build system uses -Werror extensively. Fails the build on
+  # minor deprecations of dependencies.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   cmakeFlags = [
     "-DWZ_DISTRIBUTOR=NixOS"
     # The cmake builder automatically sets CMAKE_INSTALL_BINDIR to an absolute
