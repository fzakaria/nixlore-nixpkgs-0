From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xserver: inform xserver about externally configured drivers
Date: Thu, 19 Feb 2026 05:24:10 +0000
Message-ID: <491981.patch.11f165a094d7@nixpkgs.nixlore.dev>
In-Reply-To: <491981@nixpkgs.nixlore.dev>
References: <491981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491981/commits/11f165a094d7d3a5e4cc0c39ff9e36ef1548edeb
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new (internal) option to let the xserver module know
about externally configured drivers (i.e., drivers that this module
should treat as "configured" but otherwise ignore). Without this, the
xserver module will think the driver hasn't been configured and throw an
error.

This commit also expands the documentation to explain when to choose
`drivers` versus `externallyConfiguredDrivers`.
---
 nixos/modules/services/x11/xserver.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index fd52b0023d94..b33e6f4ddda1 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -497,7 +497,25 @@ in
         internal = true;
         description = ''
           A list of attribute sets specifying drivers to be loaded by
-          the X11 server.
+          the X11 server. This module will create a Device section in
+          the Xorg config for every driver listed here, along with a
+          Screen section if the driver's {option}`display` attribute is
+          `true`. If such configuration sections should not be created,
+          use {options}`services.xserver.externallyConfiguredDrivers`
+          instead.
+
+          Users should not add drivers to this option but should instead
+          add drivers to {option}`services.xserver.videoDrivers`.
+        '';
+      };
+
+      externallyConfiguredDrivers = mkOption {
+        type = types.listOf types.str;
+        internal = true;
+        description = ''
+          A list of externally configured drivers (by name). Modules that
+          manually configure their drivers should add said drivers to this
+          list to let this module know that the driver has been configured.
         '';
       };
 
@@ -865,7 +883,9 @@ in
       }
     ]
     ++ map (driver: {
-      assertion = builtins.elem driver (builtins.catAttrs "name" cfg.drivers);
+      assertion = builtins.elem driver (
+        (builtins.catAttrs "name" cfg.drivers) ++ cfg.externallyConfiguredDrivers
+      );
       message = "Unknown X11 driver ‘${driver}’ specified in `services.xserver.videoDrivers`.";
     }) cfg.videoDrivers;
 
