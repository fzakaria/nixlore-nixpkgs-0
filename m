From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.19.0 -> 0.19.2
Date: Fri, 27 Nov 2026 06:41:09 +0000
Message-ID: <593990.patch.f879fce75c85@nixpkgs.nixlore.dev>
In-Reply-To: <593990@nixpkgs.nixlore.dev>
References: <593990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593990/commits/f879fce75c85a4a520ff8d6749f7c016f60ae960
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/moonshine.nix | 2 ++
 pkgs/by-name/mo/moonshine/package.nix           | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index 03c2a3d54554..c5824a41b3ce 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -150,6 +150,8 @@ in
       ];
     });
 
+    security.polkit.enable = true;
+
     services.udev.packages = [ cfg.package ];
 
     systemd.services.moonshine = {
diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index 079357dceccf..2723656465c0 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -93,18 +93,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.19.0";
+  version = "0.19.2";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9nHJpSQg/yK9RgTSnxPPpKcIYzAZONTMyD9DNpPbKZw=";
+    hash = "sha256-/oF/aM8/NPHGelFEZHajK0VSFAiHr23OicJSj6KPR3s=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-hcx6XWb86rwT+aFCEr1r8ynJtYRbRTi0A8EYBAqP0ho=";
+  cargoHash = "sha256-iGU1aAs7tPdsFYZ0juHbF4sAbqLVJeoK4Tg7usQz2zA=";
 
   cargoBuildFlags = [
     "-p"
