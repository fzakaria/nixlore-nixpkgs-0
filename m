From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-ng: do not handle build exceptions in re-exec
Date: Thu, 09 Oct 2025 17:48:43 +0000
Message-ID: <450376.patch.842d7ae411da@nixpkgs.nixlore.dev>
In-Reply-To: <450376@nixpkgs.nixlore.dev>
References: <450376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450376/commits/842d7ae411da007e37f280e8026800a492fba249
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Classic `nixos-rebuild` bails-out if re-exec fails, but
`nixos-rebuild-ng` tries to keep going. The problem this is causing is
that failures in re-exec evaluation almost always are errors in the user
configuration, for example:

```diff
diff --git i/modules/nixos/default.nix w/modules/nixos/default.nix
index 1d8ef762..cb7e2c9d 100644
--- i/modules/nixos/default.nix
+++ w/modules/nixos/default.nix
@@ -11,6 +11,6 @@
     ./nix
     ./server
     ./system
-    ./window-manager
+    ./window-manager;
   ];
 }
```

And if you try to run, you get the following output:

```
$ nixos-rebuild switch
warning: Git tree '/etc/nixos' is dirty
error:
       … while calling the 'seq' builtin
         at /nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source/lib/modules.nix:361:18:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          362|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source/lib/modules.nix:297:9:
          296|       checkUnmatched =
          297|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          298|           let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: syntax error, unexpected ';'
       at /nix/store/c7zc5zg8c2hfnk7ihxaq574c83kjqav3-source/modules/nixos/default.nix:14:21:
           13|     ./system
           14|     ./window-manager;
             |                     ^
           15|   ];
warning: could not build a newer version of nixos-rebuild, using current version
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       … while calling the 'seq' builtin
         at /nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source/lib/modules.nix:361:18:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          362|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source/lib/modules.nix:297:9:
          296|       checkUnmatched =
          297|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [ ] then
             |         ^
          298|           let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: syntax error, unexpected ';'
       at /nix/store/c7zc5zg8c2hfnk7ihxaq574c83kjqav3-source/modules/nixos/default.nix:14:21:
           13|     ./system
           14|     ./window-manager;
             |                     ^
           15|   ];
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."blackrockshooter-nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

The error is printed twice because we first try to eval (and fail) for
re-exec and since we keep going the actual build also fails. Since
classic `nixos-rebuild` bails out in the re-exec eval failure, it should
be safe to not handle the exception here.
---
 .../src/nixos_rebuild/services.py             | 37 ++++++++-----------
 1 file changed, 16 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 0e47f5f0cd50..d99089a44d34 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -4,7 +4,6 @@ import logging
 import os
 import sys
 from pathlib import Path
-from subprocess import CalledProcessError
 from typing import Final
 
 from . import nix, tmpdir
@@ -26,26 +25,22 @@ def reexec(
     flake_build_flags: Args,
 ) -> None:
     drv = None
-    try:
-        # Parsing the args here but ignore ask_sudo_password since it is not
-        # needed and we would end up asking sudo password twice
-        if flake := Flake.from_arg(args.flake, Remote.from_arg(args.target_host, None)):
-            drv = nix.build_flake(
-                NIXOS_REBUILD_ATTR,
-                flake,
-                flake_build_flags | {"no_link": True},
-            )
-        else:
-            build_attr = BuildAttr.from_arg(args.attr, args.file)
-            drv = nix.build(
-                NIXOS_REBUILD_ATTR,
-                build_attr,
-                build_flags | {"no_out_link": True},
-            )
-    except CalledProcessError:
-        logger.warning(
-            "could not build a newer version of nixos-rebuild, using current version",
-            exc_info=logger.isEnabledFor(logging.DEBUG),
+    # Parsing the args here but ignore ask_sudo_password since it is not
+    # needed and we would end up asking sudo password twice
+    if flake := Flake.from_arg(
+        args.flake, Remote.from_arg(args.target_host, ask_sudo_password=None)
+    ):
+        drv = nix.build_flake(
+            NIXOS_REBUILD_ATTR,
+            flake,
+            flake_build_flags | {"no_link": True},
+        )
+    else:
+        build_attr = BuildAttr.from_arg(args.attr, args.file)
+        drv = nix.build(
+            NIXOS_REBUILD_ATTR,
+            build_attr,
+            build_flags | {"no_out_link": True},
         )
 
     if drv:
