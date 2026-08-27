From: "Dobrisan Rares Florin" <rares.dobrisan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/rtl-tcp: init module
Date: Thu, 27 Aug 2026 14:25:56 +0000
Message-ID: <557069.patch.e6aaca05319b@nixpkgs.nixlore.dev>
In-Reply-To: <557069@nixpkgs.nixlore.dev>
References: <557069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557069/commits/e6aaca05319b3abf08a33673c581774492461e60
X-GitHub-Login: The-Bober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  8 ++++++++
 nixos/modules/services/hardware/rtl-tcp.nix | 14 ++++++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba3ae502d07c..5f317cbbffd3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28578,6 +28578,14 @@
     githubId = 70479099;
     matrix = "@eyes1238:matrix.org";
   };
+  the-bober = {
+    email = "rares.dobrisan@gmail.com";
+    github = "the-bober";
+    name = "Dobrisan Rares Florin";
+    githubId = 57683192;
+    matrix = "@bobe:tchncs.de";
+    keys = [ { fingerprint = "0C15 3680 68EC D1B3 B324 9E99 01DC 0D38 7CA1 7B2A"; } ];
+  };
   theaninova = {
     name = "Thea Schöbl";
     email = "dev@theaninova.de";
diff --git a/nixos/modules/services/hardware/rtl-tcp.nix b/nixos/modules/services/hardware/rtl-tcp.nix
index f9b8308f030c..18d2ad5bf978 100644
--- a/nixos/modules/services/hardware/rtl-tcp.nix
+++ b/nixos/modules/services/hardware/rtl-tcp.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.services.rtl-tcp;
@@ -30,7 +35,12 @@ in
     extraArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
-      example = [ "-g" "29" "-b" "16" ];
+      example = [
+        "-g"
+        "29"
+        "-b"
+        "16"
+      ];
       description = "Additional command-line arguments to pass to rtl_tcp.";
     };
   };
