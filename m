From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.mkDerivation: merge package meta instead of replacing it
Date: Tue, 10 Nov 2026 21:09:29 +0000
Message-ID: <586405.patch.257995b12776@nixpkgs.nixlore.dev>
In-Reply-To: <586405@nixpkgs.nixlore.dev>
References: <586405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586405/commits/257995b12776c6fa1e5ddb7e5f15bbf78707a458
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages in `openbsd.*` that set their own `meta` (e.g. `meta.mainProgram`) replaced the default `meta` of `openbsd.mkDerivation` instead of merging into it, so they lost `platforms = lib.platforms.openbsd` and Hydra tried to build them with the Linux toolchain (`login_cap.h`, `net/if_dl.h`, `db.h`, ... not found). `freebsd.mkDerivation` already merges `attrs.meta`.

Merge `attrs.meta` into the default `meta`. `openbsd.{cap_mkdb,mount,pfctl,su,sysctl}` are no longer available on Linux, while the cross build (`pkgsCross.x86_64-openbsd.openbsd.su`) still evaluates. `openbsd.makefs` sets `platforms.all` on purpose and still fails on Linux (`util.h`); that is not touched here.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index 7bc9aa4c15e9..a6f4ab3f41b7 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -94,7 +94,8 @@ lib.makeOverridable (
         maintainers = with lib.maintainers; [ ericson2314 ];
         platforms = lib.platforms.openbsd;
         license = lib.licenses.bsd2;
-      };
+      }
+      // attrs.meta or { };
     }
     // lib.optionalAttrs stdenv'.hasCC {
       # TODO should CC wrapper set this?
@@ -105,6 +106,9 @@ lib.makeOverridable (
       dontBuild = true;
     }
     // lib.optionalAttrs stdenv'.hostPlatform.isStatic { NOLIBSHARED = true; }
-    // (removeAttrs attrs [ "extraNativeBuildInputs" ])
+    // (removeAttrs attrs [
+      "extraNativeBuildInputs"
+      "meta"
+    ])
   )
 )
