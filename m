From: "midischwarz12" <midischwarz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nh: meta rewrite
Date: Sun, 30 Nov 2025 01:19:08 +0000
Message-ID: <466437.patch.24696305aa50@nixpkgs.nixlore.dev>
In-Reply-To: <466437@nixpkgs.nixlore.dev>
References: <466437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466437/commits/24696305aa507acb182bc40e20916968f76c3f5e
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use a consistent meta.priority default
- prevent hydra build
---
 pkgs/by-name/nh/nh/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 29032d5ce713..924c613dbc8b 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -13,7 +13,7 @@ let
 in
 symlinkJoin {
   pname = "nh";
-  inherit (unwrapped) version meta;
+  inherit (unwrapped) version;
 
   paths = [
     unwrapped
@@ -27,4 +27,20 @@ symlinkJoin {
     wrapProgram $out/bin/nh \
       --prefix PATH : ${lib.makeBinPath runtimeDeps}
   '';
+
+  meta = {
+    inherit (unwrapped.meta)
+      changelog
+      description
+      homepage
+      license
+      mainProgram
+      maintainers
+      ;
+
+    # To prevent builds on hydra
+    hydraPlatforms = [ ];
+    # prefer wrapper over the package
+    priority = (unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
 }
