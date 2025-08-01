From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] nixos/documentation/modular-services: init
Date: Fri, 01 Aug 2025 20:22:26 +0000
Message-ID: <430209.patch.a458f349e54c@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/a458f349e54c995791a5163799c37f9e4b1a942a
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Render documentation for modular services.
https://nixos.org/manual/nixos/unstable/#modular-services

This is admittedly not a great solution, but it is a rather simple
solution that we can use until we develop a proper one.

Flaws:
- These are rendered in the NixOS documentation, but modular services
  are not meant to be exclusive to NixOS.
- They are rendered as NixOS options, but should be imported into
  service submodules.

Benefits:
- Simple
- search.nixos.org integration for free
---
 .../misc/documentation/modular-services.nix   | 31 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 nixos/modules/misc/documentation/modular-services.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
new file mode 100644
index 000000000000..07de80689658
--- /dev/null
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -0,0 +1,31 @@
+/**
+  Renders documentation for modular services.
+  For inclusion into documentation.nixos.extraModules.
+*/
+{ lib, pkgs, ... }:
+let
+  /**
+    Causes a modular service's docs to be rendered.
+    This is an intermediate solution until we have "native" service docs in some nicer form.
+  */
+  fakeSubmodule =
+    module:
+    lib.mkOption {
+      type = lib.types.submoduleWith {
+        modules = [ module ];
+      };
+      description = "This is a [modular service](https://nixos.org/manual/nixos/unstable/#modular-services), which can be imported into a NixOS configuration using the [`system.services`](https://search.nixos.org/options?channel=unstable&show=system.services&query=modular+service) option.";
+    };
+
+  modularServicesModule = {
+    _file = "${__curPos.file}:${toString __curPos.line}";
+    options = {
+      "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
+    };
+  };
+in
+{
+  documentation.nixos.extraModules = [
+    modularServicesModule
+  ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eb52b87a22b5..38881059011b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -139,6 +139,7 @@
   ./misc/assertions.nix
   ./misc/crashdump.nix
   ./misc/documentation.nix
+  ./misc/documentation/modular-services.nix
   ./misc/extra-arguments.nix
   ./misc/ids.nix
   ./misc/label.nix
