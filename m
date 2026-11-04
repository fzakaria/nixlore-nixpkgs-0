From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/scx-loader: improve descriptions
Date: Wed, 04 Nov 2026 00:36:23 +0000
Message-ID: <582932.patch.78faacd19814@nixpkgs.nixlore.dev>
In-Reply-To: <582932@nixpkgs.nixlore.dev>
References: <582932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582932/commits/78faacd19814d14efc5c615d8c618a2f19e321f1
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/scx-loader.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
index 7a64b39ed4ef..2aaa6e574c47 100644
--- a/nixos/modules/services/scheduling/scx-loader.nix
+++ b/nixos/modules/services/scheduling/scx-loader.nix
@@ -17,7 +17,7 @@ let
 in
 {
   options.services.scx-loader = {
-    enable = lib.mkEnableOption "SCX Loader service, a daemon to run schedulers from userspace using dbus. This requires kernel version 6.12 and later.";
+    enable = lib.mkEnableOption "SCX-Loader service, a daemon to run sched_ext schedulers, with a D-Bus interface to manage them with `scxctl`";
 
     package = lib.mkPackageOption pkgs "scx-loader" { };
 
@@ -27,7 +27,7 @@ in
       defaultText = lib.literalExpression "[ pkgs.scx.rustscheds ]";
       example = lib.literalExpression "[ pkgs.scx.full ]";
       description = ''
-        `scx` package to use. Defaults to `scx.rustscheds`, which includes all currently by `scx_loader` supported schedulers.
+        `scx` package to use. Defaults to `scx.rustscheds`, which includes all currently supported schedulers.
       '';
     };
 
@@ -42,7 +42,7 @@ in
             example = "scx_bpfland";
             description = ''
               Default scheduler that will be started automatically when `scx_loader` starts.
-              If not set or set to an empty string, `scx_loader` will not start any scheduler by default.
+              If not set or set to an empty string, `scx_loader` will not automatically start any scheduler.
             '';
           };
         };
