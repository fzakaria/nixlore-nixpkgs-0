From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/graphics: expose driver runtime closures
Date: Tue, 24 Nov 2026 21:27:02 +0000
Message-ID: <592709.patch.d99a2104c2e1@nixpkgs.nixlore.dev>
In-Reply-To: <592709@nixpkgs.nixlore.dev>
References: <592709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592709/commits/d99a2104c2e141f0844b19750599ea7e457d1a14
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/modules/hardware/graphics.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
index 627cf19333bf..39174b53982a 100644
--- a/nixos/modules/hardware/graphics.nix
+++ b/nixos/modules/hardware/graphics.nix
@@ -16,6 +16,8 @@ let
     name = "graphics-drivers-32bit";
     paths = [ cfg.package32 ] ++ cfg.extraPackages32;
   };
+
+  driverClosure = drivers: "${pkgs.closureInfo { rootPaths = [ drivers ]; }}/store-paths";
 in
 {
   imports = [
@@ -132,6 +134,8 @@ in
 
     systemd.tmpfiles.settings.graphics-driver = {
       "/run/opengl-driver"."L+".argument = toString driversEnv;
+      # Let sandboxed clients find the dependencies of the installed graphics drivers.
+      "/run/opengl-driver-closure"."L+".argument = driverClosure driversEnv;
       "/run/opengl-driver-32" =
         if pkgs.stdenv.hostPlatform.isi686 then
           { "L+".argument = "opengl-driver"; }
@@ -139,6 +143,13 @@ in
           { "L+".argument = toString driversEnv32; }
         else
           { "r" = { }; };
+      "/run/opengl-driver-32-closure" =
+        if pkgs.stdenv.hostPlatform.isi686 then
+          { "L+".argument = "opengl-driver-closure"; }
+        else if cfg.enable32Bit then
+          { "L+".argument = driverClosure driversEnv32; }
+        else
+          { "r" = { }; };
     };
 
     hardware.graphics.package = lib.mkDefault pkgs.mesa;
