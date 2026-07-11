From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/modular-services: attribute maintainers to both halves of a service
Date: Sat, 11 Jul 2026 21:34:58 +0000
Message-ID: <540863.patch.770d02d043c3@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863/commits/770d02d043c3be86aa8de6090a7c60b0d2cae1b4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split of system-specific configuration out of the pure `pkgs/**/service.nix`
modules left the new `nixos/modules/system/service/modular/<pkg>/<svc>/system.nix`
files with no recorded owner. Both halves now declare the maintainers of the
modular service, so ownership survives the split and the two lists can diverge
later.

For that attribution to land on the right file, the variant registry has to
register paths rather than `import <path>`: a bare `import` yields a function,
which carries no `_file`, so the module system falls back to attributing the
variant to wherever the `deferredModule` was defined. `nixosTests.modularServiceVariants`
covers this, checking that each service's `meta.maintainers` keys name both real
files and contain no `, via option ` fallback.

Registering paths makes the default of `modularServices` renderable, so it needs
a `defaultText`: without one the option documentation refers to the sandboxed
copy of the module tree, which `lazy-options.json` disallows.

Assisted-by: Claude:claude-opus-5
---
 nixos/lib/default.nix                         |  2 +-
 .../system/service/modular/default.nix        | 27 ++---
 .../modular/git-pages/default/system.nix      |  4 +
 .../modular/holo-daemon/default/system.nix    |  3 +-
 .../service/modular/php/default/system.nix    |  3 +-
 nixos/modules/system/service/modular/test.nix | 99 +++++++++++++++++++
 .../modular/trailbase/default/system.nix      |  6 +-
 .../system/service/systemd/defaults.nix       |  4 +
 nixos/tests/all-tests.nix                     |  3 +
 9 files changed, 136 insertions(+), 15 deletions(-)
 create mode 100644 nixos/modules/system/service/modular/test.nix

diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
index 112432b43500..0c7665970fda 100644
--- a/nixos/lib/default.nix
+++ b/nixos/lib/default.nix
@@ -40,7 +40,7 @@ in
     ;
 
   # Environment-specific variants of the modular services, keyed by
-  # `<pkg>.<service>.<environment>`. See
+  # `<environment>.<pkg>.<service>`. See
   # nixos/modules/system/service/modular/default.nix.
   modularServices = import ../modules/system/service/modular;
 
diff --git a/nixos/modules/system/service/modular/default.nix b/nixos/modules/system/service/modular/default.nix
index 8bb57c85b09d..03be3f1dc0be 100644
--- a/nixos/modules/system/service/modular/default.nix
+++ b/nixos/modules/system/service/modular/default.nix
@@ -1,5 +1,5 @@
 # Aggregation registry for modular services, keyed by
-# `<pkg>.<service>.<environment>`.
+# `<environment>.<pkg>.<service>`.
 #
 # Each service instance (matching `passthru.services.<name>`) gets an entry per
 # supported environment. Today only the `system` (NixOS system) environment is
@@ -8,19 +8,24 @@
 # Every modular service is enumerated here - including those with no
 # environment-specific configuration - so the directory advertises which
 # services are supported on the NixOS system environment.
+#
+# Entries are paths, not `import <path>`. A bare `import` yields a function,
+# which carries no `_file`, so the module system attributes the variant to
+# wherever the `deferredModule` was defined instead of to the variant's own
+# file. See ./test.nix.
 {
   system = {
-    ghostunnel.default = import ./ghostunnel/default/system.nix;
-    snid.default = import ./snid/default/system.nix;
-    ktls-utils.default = import ./ktls-utils/default/system.nix;
+    ghostunnel.default = ./ghostunnel/default/system.nix;
+    snid.default = ./snid/default/system.nix;
+    ktls-utils.default = ./ktls-utils/default/system.nix;
     autopush-rs = {
-      autoconnect = import ./autopush-rs/autoconnect/system.nix;
-      autoendpoint = import ./autopush-rs/autoendpoint/system.nix;
+      autoconnect = ./autopush-rs/autoconnect/system.nix;
+      autoendpoint = ./autopush-rs/autoendpoint/system.nix;
     };
-    php.default = import ./php/default/system.nix;
-    holo-daemon.default = import ./holo-daemon/default/system.nix;
-    python-http-server.default = import ./python-http-server/default/system.nix;
-    git-pages.default = import ./git-pages/default/system.nix;
-    trailbase.default = import ./trailbase/default/system.nix;
+    php.default = ./php/default/system.nix;
+    holo-daemon.default = ./holo-daemon/default/system.nix;
+    python-http-server.default = ./python-http-server/default/system.nix;
+    git-pages.default = ./git-pages/default/system.nix;
+    trailbase.default = ./trailbase/default/system.nix;
   };
 }
diff --git a/nixos/modules/system/service/modular/git-pages/default/system.nix b/nixos/modules/system/service/modular/git-pages/default/system.nix
index 1dd2421d649b..37b16f46c3d5 100644
--- a/nixos/modules/system/service/modular/git-pages/default/system.nix
+++ b/nixos/modules/system/service/modular/git-pages/default/system.nix
@@ -12,6 +12,10 @@ in
 {
   _class = "service";
   imports = [ ./default.nix ];
+  meta.maintainers = with lib.maintainers; [
+    dtomvan
+    phanirithvij
+  ];
   config = {
     systemd.service = {
       description = "Forge-agnostic static site server";
diff --git a/nixos/modules/system/service/modular/holo-daemon/default/system.nix b/nixos/modules/system/service/modular/holo-daemon/default/system.nix
index ffdd1e531bb9..83273aeb93d9 100644
--- a/nixos/modules/system/service/modular/holo-daemon/default/system.nix
+++ b/nixos/modules/system/service/modular/holo-daemon/default/system.nix
@@ -1,8 +1,9 @@
-{ ... }:
+{ lib, ... }:
 {
   # holo-daemon has no system (NixOS) specific configuration; this variant
   # exists so the service is advertised as supported on the NixOS system
   # environment.
   _class = "service";
   imports = [ ./default.nix ];
+  meta.maintainers = with lib.maintainers; [ themadbit ];
 }
diff --git a/nixos/modules/system/service/modular/php/default/system.nix b/nixos/modules/system/service/modular/php/default/system.nix
index e1f92b4b6ad5..f2b15c69a702 100644
--- a/nixos/modules/system/service/modular/php/default/system.nix
+++ b/nixos/modules/system/service/modular/php/default/system.nix
@@ -1,7 +1,8 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 {
   _class = "service";
   imports = [ ./default.nix ];
+  meta.maintainers = with lib.maintainers; [ aanderse ];
   config = {
     # Reload signal for php-fpm; sets systemd's `ExecReload`.
     systemd.mainExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
diff --git a/nixos/modules/system/service/modular/test.nix b/nixos/modules/system/service/modular/test.nix
new file mode 100644
index 000000000000..bc2dcdffdb4e
--- /dev/null
+++ b/nixos/modules/system/service/modular/test.nix
@@ -0,0 +1,99 @@
+# Run:
+#   nix-build -A nixosTests.modularServiceVariants
+#
+# Checks that the service variants registered in ./default.nix keep their file
+# attribution. Registering a variant as `import ./<pkg>/<svc>/system.nix`
+# instead of `./<pkg>/<svc>/system.nix` yields a bare function, which carries no
+# `_file`, so the module system falls back to the location where the
+# `deferredModule` was defined and the variant's own file is lost.
+#
+# `meta.maintainers` makes that observable: it merges to an attribute set that
+# maps defining file to maintainers, so its keys are exactly the files that
+# contributed to the service.
+
+{
+  evalSystem,
+  runCommand,
+  lib,
+  ...
+}:
+
+let
+  machine = evalSystem (
+    { config, ... }:
+    {
+      system.services.holod.imports = [ config.modularServices.holo-daemon.default ];
+      system.services.phpfpm.imports = [ config.modularServices.php.default ];
+
+      # irrelevant stuff
+      system.stateVersion = "25.05";
+      fileSystems."/" = {
+        device = "/test/dummy";
+        fsType = "auto";
+      };
+      boot.loader.grub.enable = false;
+    }
+  );
+
+  sourcesOf = name: lib.attrNames machine.config.system.services.${name}.meta.maintainers;
+
+  # Both halves of a modular service declare the maintainers of that service:
+  # the pure module under `pkgs/`, and the NixOS-specific variant under
+  # `nixos/modules/system/service/modular/`.
+  expected = {
+    holod = [
+      "/nixos/modules/system/service/modular/holo-daemon/default/system.nix"
+      "/pkgs/by-name/ho/holo-daemon/service.nix"
+    ];
+    phpfpm = [
+      "/nixos/modules/system/service/modular/php/default/system.nix"
+      "/pkgs/development/interpreters/php/service.nix"
+    ];
+  };
+
+  checkService =
+    name: suffixes:
+    let
+      sources = sourcesOf name;
+      missing = lib.filter (suffix: !(lib.any (lib.hasSuffix suffix) sources)) suffixes;
+      # The attribution `import` would produce instead of the variant's own file.
+      fallbacks = lib.filter (lib.hasInfix ", via option ") sources;
+    in
+    lib.optional (missing != [ ]) ''
+      service `${name}' is missing maintainer attribution for:
+        ${lib.concatStringsSep "\n    " missing}
+    ''
+    ++ lib.optional (fallbacks != [ ]) ''
+      service `${name}' has fallback attribution, so a variant lost its `_file':
+        ${lib.concatStringsSep "\n    " fallbacks}
+    '';
+
+  failures = lib.concatLists (lib.mapAttrsToList checkService expected);
+
+  report = lib.concatStringsSep "\n" (
+    lib.mapAttrsToList (name: _: "${name}:\n  ${lib.concatStringsSep "\n  " (sourcesOf name)}") expected
+  );
+in
+
+lib.throwIf (failures != [ ])
+  ''
+    Modular service maintainer attribution is wrong:
+
+    ${lib.concatStringsSep "\n" failures}
+    Attribution found:
+    ${report}
+  ''
+  runCommand
+  "test-modular-service-variants"
+  {
+    passthru = {
+      inherit machine;
+    };
+  }
+  ''
+    cat <<'EOF'
+    ${report}
+    EOF
+    echo 🐬👍
+    touch $out
+  ''
diff --git a/nixos/modules/system/service/modular/trailbase/default/system.nix b/nixos/modules/system/service/modular/trailbase/default/system.nix
index db6213c946c3..302723c18cd9 100644
--- a/nixos/modules/system/service/modular/trailbase/default/system.nix
+++ b/nixos/modules/system/service/modular/trailbase/default/system.nix
@@ -1,7 +1,11 @@
-{ ... }:
+{ lib, ... }:
 {
   _class = "service";
   imports = [ ./default.nix ];
+  meta = {
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
   config = {
     systemd.service = {
       description = "TrailBase";
diff --git a/nixos/modules/system/service/systemd/defaults.nix b/nixos/modules/system/service/systemd/defaults.nix
index 18fb5a44ace9..abda8bb71360 100644
--- a/nixos/modules/system/service/systemd/defaults.nix
+++ b/nixos/modules/system/service/systemd/defaults.nix
@@ -22,5 +22,9 @@ in
       ```
     '';
     default = (import ../modular).system;
+    # The default is an attribute set of paths into the module tree. Rendering
+    # it would make the option documentation refer to the sandboxed copy of
+    # that tree, which `lazy-options.json` disallows.
+    defaultText = lib.literalExpression "(import ../modular).system";
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..f1f9bc9edcc4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1162,6 +1162,9 @@ in
   modularService = pkgsLinux.callPackage ../modules/system/service/systemd/test.nix {
     inherit evalSystem;
   };
+  modularServiceVariants = pkgsLinux.callPackage ../modules/system/service/modular/test.nix {
+    inherit evalSystem;
+  };
   moduleStateRevisions = pkgs.callPackage ./moduleStateRevisions.nix { };
   molly-brown = runTest ./molly-brown.nix;
   mollysocket = runTest ./mollysocket.nix;
