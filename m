From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-rs: passthru `selectedPlugins`
Date: Thu, 29 Jan 2026 01:36:00 +0000
Message-ID: <484937.patch.ae6f06d34dbb@nixpkgs.nixlore.dev>
In-Reply-To: <484937@nixpkgs.nixlore.dev>
References: <484937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484937/commits/ae6f06d34dbb91cc454189f43972538ea9eb7968
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows one to more easily blacklist specific plugins, e.g.

```
gst_all_1.gst-plugins-rs.override {
  plugins = lib.remove "ffv1" gst_all_1.gst-plugins-rs.selectedPlugins;
}
```
---
 pkgs/development/libraries/gstreamer/rs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 01beb2532886..2cae57eacab7 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -335,6 +335,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    inherit selectedPlugins;
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       versionCheck = true;
