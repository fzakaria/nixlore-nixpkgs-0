From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.redatamx: fix build, set unfree
Date: Wed, 15 Jul 2026 17:07:07 +0000
Message-ID: <542296.patch.fe61be702fb3@nixpkgs.nixlore.dev>
In-Reply-To: <542296@nixpkgs.nixlore.dev>
References: <542296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542296/commits/fe61be702fb3044b10a583d7115757458b5dfa6b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 53 ++++++++++++++++++++------
 1 file changed, 42 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d8393cdcf898..9a2f85975912 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2863,19 +2863,50 @@ let
       postPatch = "patchShebangs configure";
     });
 
-    redatamx = old.redatamx.overrideAttrs (attrs: {
-      preConfigure =
-        let
-          redatam-core = pkgs.fetchzip {
-            url = "https://redatam-core.s3.us-west-2.amazonaws.com/core-dev/linux/redatamx-core-linux-20241222.zip";
-            hash = "sha256-CagDpv7v5fj/NgaC5fmYc5UuKuBVlT3gauH2ItVnIIY=";
+    redatamx = old.redatamx.overrideAttrs (
+      finalAttrs: previousAttrs:
+      let
+        fetchCore =
+          { platform, hash }:
+          pkgs.fetchzip {
+            name = "redatam-core-${platform}-${finalAttrs.version}";
+            url = "https://redatam-core.s3.us-west-2.amazonaws.com/core-dev/${platform}/redatamx-core-${platform}-${finalAttrs.version}-final.zip";
+            inherit hash;
+          };
+      in
+      {
+        passthru = (previousAttrs.passthru or { }) // {
+          redatam-core-per-system = {
+            "x86_64-linux" = fetchCore {
+              platform = "linux";
+              hash = "sha256-LNusDc4K6B+kAd+qWo789eiQG0dToEwu/RWwoFEjgRo=";
+            };
+            "aarch64-darwin" = fetchCore {
+              platform = "macos-arm64";
+              hash = "sha256-l7qLjM6jDtytAPgY7qVuVPEE6HUnZ1fPFxAzS6VnFY4=";
+            };
           };
-        in
-        ''
-          mkdir -p ./inst/redengine/
-          cp ${redatam-core}/lib/libredengine-1.0.0-rc2.so ./inst/redengine/libredengine-1.0.0-rc2.so
+
+          redatam-core = finalAttrs.passthru.redatam-core-per-system.${stdenv.hostPlatform.system};
+        };
+
+        # upstream is checking for the wrong filename, so it tries and fails to download redatam-core
+        # even if it's already installed to the target location, so let's just disable the check
+        postPatch = ''
+          substituteInPlace configure \
+            --replace-fail '[ ! -e inst/redengine/$engine_file ]' 'false'
         '';
-    });
+
+        preConfigure = ''
+          install -Dm755 ${finalAttrs.passthru.redatam-core}/lib/libredengine* -t ./inst/redengine/
+        '';
+
+        meta = (previousAttrs.meta or { }) // {
+          platforms = lib.attrNames finalAttrs.passthru.redatam-core-per-system;
+          license = lib.licenses.unfree; # See https://github.com/ideasybits/redatamx4r/blob/main/inst/License.txt
+        };
+      }
+    );
 
     redland = old.redland.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
