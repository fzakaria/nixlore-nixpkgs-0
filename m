From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] singularity: fix tests.image-hello-cowsay
Date: Fri, 05 Jun 2026 22:22:59 +0000
Message-ID: <528612.patch.3939b1c0c0bc@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612/commits/3939b1c0c0bcbee26e566d34f876a8098bc4b2d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since SingularityCE 4.4.2, helper binaries (mksquashfs, unsquashfs, ...)
are located via the "root search path" / "user search path" config
directives instead of $PATH, so the wrapped PATH was ignored and
mksquashfs could not be found. Inject the Nixpkgs binary paths into the
search-path defaults in config.go.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../virtualization/singularity/packages.nix   | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index 89edac27630b..fdac8c6cbc94 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -43,7 +43,7 @@ let
       };
 
   singularity =
-    callPackage
+    (callPackage
       (import ./generic.nix rec {
         pname = "singularity-ce";
         version = "4.4.2";
@@ -82,8 +82,28 @@ let
           "internal/pkg/util/env/clean.go" = [
             "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
           ];
+          # Since 4.4.2, SingularityCE locates helper binaries (mount,
+          # mksquashfs, fusermount, ...) only via the "root search path" and
+          # "user search path" directives, no longer via env.DefaultPath.
+          # root search path (user search path is handled in postPatch below)
+          "pkg/util/singularityconf/config.go" = [
+            "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
+          ];
         };
-      };
+      }
+    ).overrideAttrs
+      (prevAttrs: {
+        postPatch =
+          prevAttrs.postPatch or ""
+          # Inject the Nixpkgs binary paths into the default user search path,
+          # after "$PATH" to keep the pre-4.4.2 lookup order.
+          + ''
+            substituteInPlace pkg/util/singularityconf/config.go \
+              --replace-fail \
+                '"$PATH:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"' \
+                "\"\$PATH:$systemDefaultPath''${systemDefaultPath:+:}/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin''${inputsDefaultPath:+:}$inputsDefaultPath\""
+          '';
+      });
 
   genOverridenNixos =
     package: packageName:
