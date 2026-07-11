From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] modules/generic/meta-maintainers: don't attribute this file to every importer
Date: Sat, 11 Jul 2026 21:34:57 +0000
Message-ID: <540863.patch.581f52d127aa@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863/commits/581f52d127aa1aa47f274c930fddccc863b046dd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.maintainers` merges to an attrset mapping defining file to maintainer
list, so the definition in `meta-maintainers.nix` itself added a key for that
file to every module system that imports it - NixOS (`nixos/modules/misc/meta.nix`)
and modular services (`lib/services/service.nix`) alike. Declaring the option is
not the same as maintaining everything that uses it.

Record ownership of the file in `ci/OWNERS` instead, which is what actually
requests reviews.

Assisted-by: Claude:claude-opus-5
---
 ci/OWNERS                                 |  2 ++
 lib/modules/generic/meta-maintainers.nix  | 11 +++++++----
 modules/generic/meta-maintainers/test.nix | 13 +++++++++----
 3 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 4d148479f9f1..6b7bba495546 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -48,6 +48,8 @@
 /lib/options.nix            @infinisil @roberth @hsjobeki @llakala
 /lib/tests/modules.sh       @infinisil @roberth @hsjobeki
 /lib/tests/modules          @infinisil @roberth @hsjobeki
+/lib/modules/generic        @nbp @roberth
+/modules/generic            @nbp @roberth
 ## Libraries / Nix-implementation-dependent tests
 /lib/tests/release.nix       @NixOS/lix-maintainers @xokdvium
 /lib/tests/test-with-nix.nix @NixOS/lix-maintainers @xokdvium
diff --git a/lib/modules/generic/meta-maintainers.nix b/lib/modules/generic/meta-maintainers.nix
index 4c8e0bf5fb5b..6d28679b83bf 100644
--- a/lib/modules/generic/meta-maintainers.nix
+++ b/lib/modules/generic/meta-maintainers.nix
@@ -52,8 +52,11 @@ in
       };
     };
   };
-  meta.maintainers = with lib.maintainers; [
-    pierron
-    roberth
-  ];
+
+  # This module deliberately does not define `meta.maintainers` for itself.
+  # It is imported by every module system that offers the option - NixOS
+  # (`nixos/modules/misc/meta.nix`, through `modules/generic/meta-maintainers.nix`)
+  # and modular services (`lib/services/service.nix`) - so a definition here
+  # would attribute this file's maintainers to every module and every service
+  # that imports it. Ownership of this file is recorded in `ci/OWNERS` instead.
 }
diff --git a/modules/generic/meta-maintainers/test.nix b/modules/generic/meta-maintainers/test.nix
index aff61454f4c6..abec73318b90 100644
--- a/modules/generic/meta-maintainers/test.nix
+++ b/modules/generic/meta-maintainers/test.nix
@@ -31,17 +31,22 @@ rec {
         _file = "ghost.nix";
         meta.maintainers = [ ghost ];
       }
+      {
+        _file = "poltergeist.nix";
+        meta.maintainers = [ lib.maintainers.roberth ];
+      }
     ];
   };
 
+  # Each defining file gets its own entry, and the declaring module
+  # (`lib/modules/generic/meta-maintainers.nix`) gets none, because declaring
+  # the option does not make its author a maintainer of every module that
+  # imports it.
   test =
     assert
       example.config.meta.maintainers == {
-        ${toString ../../../lib/modules/generic/meta-maintainers.nix} = [
-          lib.maintainers.pierron
-          lib.maintainers.roberth
-        ];
         "ghost.nix" = [ ghost ];
+        "poltergeist.nix" = [ lib.maintainers.roberth ];
       };
     { };
 
