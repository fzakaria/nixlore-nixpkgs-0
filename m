From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] modules/generic/meta-maintainers: don't attribute this file to every importer
Date: Sat, 11 Jul 2026 21:34:57 +0000
Message-ID: <540863.patch.883eb212b0e1@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863/commits/883eb212b0e10538d706cbbd08ff427b95b88705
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
 ci/OWNERS                                 |  1 +
 modules/generic/meta-maintainers.nix      | 11 +++++++----
 modules/generic/meta-maintainers/test.nix | 12 ++++++++----
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 65983ab9938d..649bdba46a17 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -48,6 +48,7 @@
 /lib/options.nix            @infinisil @roberth @hsjobeki @llakala
 /lib/tests/modules.sh       @infinisil @roberth @hsjobeki
 /lib/tests/modules          @infinisil @roberth @hsjobeki
+/modules/generic            @nbp @roberth
 
 # Nixpkgs Internals
 /default.nix                                     @Ericson2314
diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
index ce37dae03db6..ee623a132790 100644
--- a/modules/generic/meta-maintainers.nix
+++ b/modules/generic/meta-maintainers.nix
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
+  # (`nixos/modules/misc/meta.nix`) and modular services
+  # (`lib/services/service.nix`) - so a definition here would attribute this
+  # file's maintainers to every module and every service that imports it.
+  # Ownership of this file is recorded in `ci/OWNERS` instead.
 }
diff --git a/modules/generic/meta-maintainers/test.nix b/modules/generic/meta-maintainers/test.nix
index a9859a6ee2dc..80122ef653ba 100644
--- a/modules/generic/meta-maintainers/test.nix
+++ b/modules/generic/meta-maintainers/test.nix
@@ -31,17 +31,21 @@ rec {
         _file = "ghost.nix";
         meta.maintainers = [ ghost ];
       }
+      {
+        _file = "poltergeist.nix";
+        meta.maintainers = [ lib.maintainers.roberth ];
+      }
     ];
   };
 
+  # Each defining file gets its own entry, and `../meta-maintainers.nix` gets
+  # none, because declaring the option does not make its author a maintainer of
+  # every module that imports it.
   test =
     assert
       example.config.meta.maintainers == {
-        ${toString ../meta-maintainers.nix} = [
-          lib.maintainers.pierron
-          lib.maintainers.roberth
-        ];
         "ghost.nix" = [ ghost ];
+        "poltergeist.nix" = [ lib.maintainers.roberth ];
       };
     { };
 
