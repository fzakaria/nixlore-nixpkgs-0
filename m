From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] libvdpau: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 08 Feb 2026 13:22:03 +0000
Message-ID: <488331.patch.f3d2d37e1230@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/f3d2d37e1230b3f4bf016482720c2f5ffbd07029
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvdpau/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvdpau/package.nix b/pkgs/by-name/li/libvdpau/package.nix
index d1c177d5307b..08346479668f 100644
--- a/pkgs/by-name/li/libvdpau/package.nix
+++ b/pkgs/by-name/li/libvdpau/package.nix
@@ -42,7 +42,9 @@ stdenv.mkDerivation rec {
     "-Dmoduledir=${mesa.driverLink}/lib/vdpau"
   ];
 
-  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-lX11";
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-lX11";
+  };
 
   # The tracing library in this package must be conditionally loaded with dlopen().
   # Therefore, we must restore the RPATH entry for the library itself that was removed by the patchelf hook.
