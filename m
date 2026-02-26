From: =?utf-8?q?Libor_Va=C5=A1=C3=AD=C4=8Dek?= <vasicek.libor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: fix VA-API feature flags renamed in Chromium 131+
Date: Thu, 26 Feb 2026 14:23:50 +0000
Message-ID: <494386.patch.a6660e463258@nixpkgs.nixlore.dev>
In-Reply-To: <494386@nixpkgs.nixlore.dev>
References: <494386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494386/commits/a6660e4632585d3d54703238480858d9eb51062e
X-GitHub-Login: Wenceslaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VaapiVideoDecoder and VaapiVideoEncoder were renamed to
AcceleratedVideoDecodeLinuxGL and AcceleratedVideoEncoder in Chromium
131. The old flags are silently ignored, leaving hardware video
encode disabled and decode potentially falling back to software.
---
 pkgs/by-name/br/brave/make-brave.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 3a8bc5f082ad..35c3ea7e109e 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -64,7 +64,7 @@
   # For GPU acceleration support on Wayland (without the lib it doesn't seem to work)
   libGL,
 
-  # For video acceleration via VA-API (--enable-features=VaapiVideoDecoder,VaapiVideoEncoder)
+  # For video acceleration via VA-API (--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder)
   libvaSupport ? stdenv.hostPlatform.isLinux,
   libva,
   enableVideoAcceleration ? libvaSupport,
@@ -146,8 +146,8 @@ let
 
   enableFeatures =
     optionals enableVideoAcceleration [
-      "VaapiVideoDecoder"
-      "VaapiVideoEncoder"
+      "AcceleratedVideoDecodeLinuxGL"
+      "AcceleratedVideoEncoder"
     ]
     ++ optional enableVulkan "Vulkan";
 
