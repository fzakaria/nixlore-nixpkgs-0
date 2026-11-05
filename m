From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildGoModule: apply fix for static builds with CGO
Date: Thu, 05 Nov 2026 18:48:09 +0000
Message-ID: <583737.patch.75a5a6c92b91@nixpkgs.nixlore.dev>
In-Reply-To: <583737@nixpkgs.nixlore.dev>
References: <583737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583737/commits/75a5a6c92b911e244e644e2acde12fac0e2f91ce
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105184809.9icHbFg88rf3LdC8lQpFHJzoZvDRw-NuWcEU-M_8-X0@z>

---
 pkgs/build-support/go/module.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3c029a3c739c..15b242e885f4 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -238,8 +238,16 @@ lib.extendMkDerivation {
 
       inherit enableParallelBuilding;
 
-      # If not set to an explicit value, set the buildid empty for reproducibility.
-      ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
+      ldflags =
+        ldflags
+        # If not set to an explicit value, set the buildid empty for reproducibility.
+        ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid="
+        ++ lib.optional (
+          # pkgsStatic builds fail without external linking while CGO is enabled
+          (!lib.any (lib.hasPrefix "-linkmode=") ldflags)
+          && stdenv.hostPlatform.isStatic
+          && finalAttrs.env.CGO_ENABLED == 1
+        ) "-linkmode=external";
 
       configurePhase =
         args.configurePhase or (
