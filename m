From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/doc: generate modular service docs from the variant registry
Date: Sat, 11 Jul 2026 21:34:59 +0000
Message-ID: <540863.patch.e4146e3b5650@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863/commits/e4146e3b565004073cc513a557c35d8357460967
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of documented modular services was maintained by hand and had already
drifted: `holo-daemon` was missing. Deriving it from
`nixos/modules/system/service/modular/default.nix` keeps it in step with the
services that exist.

The rendered modules are now the NixOS variants rather than the pure
`pkgs.<pkg>.services.<svc>` halves, so the documentation covers the half a NixOS
configuration actually gets.

Assisted-by: Claude:claude-opus-5
---
 .../misc/documentation/modular-services.nix   | 45 +++++++++++++------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..9774f685cacd 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -2,7 +2,12 @@
   Renders documentation for modular services.
   For inclusion into documentation.nixos.extraModules.
 */
-{ lib, pkgs, ... }:
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
 let
   /**
     Causes a modular service's docs to be rendered.
@@ -12,24 +17,38 @@ let
     module:
     lib.mkOption {
       type = lib.types.submoduleWith {
+        # The variants are ordinary service modules, so they expect the same
+        # arguments `system.services` provides. `pkgs` has to be a special
+        # argument: the variants reach the pure half through
+        # `imports = [ pkgs.<pkg>.services.<svc> ]`, and an argument that comes
+        # from `_module.args` is not available that early.
+        specialArgs = { inherit pkgs; };
         modules = [ module ];
       };
       description = "This is a [modular service](https://nixos.org/manual/nixos/unstable/#modular-services), which can be imported into a NixOS configuration using the [`system.services`](https://search.nixos.org/options?channel=unstable&show=system.services&query=modular+service) option.";
     };
 
+  # `python-http-server` is a fixture for nixos/tests/modular-service-etc rather
+  # than a service anyone would import, so it stays out of the manual.
+  undocumented = [ "python-http-server" ];
+
+  # Derived from the variant registry
+  # (nixos/modules/system/service/modular/default.nix) rather than listed by
+  # hand, so a newly registered service is documented without a second edit.
+  #
+  # Documenting the variants rather than the pure `pkgs.<pkg>.services.<svc>`
+  # modules also covers the NixOS-specific half of each service, which is the
+  # half a NixOS configuration gets.
   modularServicesModule = {
-    options = {
-      "<imports = [ pkgs.autopush-rs.services.autoconnect ]>" =
-        fakeSubmodule pkgs.autopush-rs.services.autoconnect;
-      "<imports = [ pkgs.autopush-rs.services.autoendpoint ]>" =
-        fakeSubmodule pkgs.autopush-rs.services.autoendpoint;
-      "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
-      "<imports = [ pkgs.git-pages.services.default ]>" = fakeSubmodule pkgs.git-pages.services.default;
-      "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
-      "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
-      "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
-      "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
-    };
+    options = lib.concatMapAttrs (
+      package:
+      lib.mapAttrs' (
+        service: module:
+        lib.nameValuePair "<imports = [ config.modularServices.${package}.${service} ]>" (
+          fakeSubmodule module
+        )
+      )
+    ) (lib.removeAttrs config.modularServices undocumented);
   };
 in
 {
