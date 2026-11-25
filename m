From: "Assil Ksiksi" <assil@ksiksi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: load uhid kernel module
Date: Wed, 25 Nov 2026 22:25:22 +0000
Message-ID: <593321.patch.e84754f829df@nixpkgs.nixlore.dev>
In-Reply-To: <593321@nixpkgs.nixlore.dev>
References: <593321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593321/commits/e84754f829df56755c2f53a0dda52fbfbb29e14c
X-GitHub-Login: aksiksi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without uhid loaded, Sunshine can't emulate non-Xbox gamepads (e.g.
DualSense) and silently falls back to an Xbox controller, since /dev/uhid
is root-only until the module loads. Load it explicitly, as the moonshine
module already does.
---
 nixos/modules/services/networking/sunshine.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 3dbb30863cc0..4cac73b80c3d 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -149,6 +149,9 @@ in
 
     hardware.uinput.enable = true;
 
+    # needed for emulating non-Xbox gamepads (e.g. DualSense) via /dev/uhid
+    boot.kernelModules = [ "uhid" ];
+
     services.udev.packages = [ cfg.package ];
 
     services.avahi = {
