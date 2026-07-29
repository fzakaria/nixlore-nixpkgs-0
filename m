From: "Brendan Taylor" <bct@diffeq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic, supersonic-wayland: 0.21.1 -> 0.22.0
Date: Wed, 29 Jul 2026 15:51:52 +0000
Message-ID: <547129.patch.8e05b2c41938@nixpkgs.nixlore.dev>
In-Reply-To: <547129@nixpkgs.nixlore.dev>
References: <547129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547129/commits/8e05b2c41938a0035e2966d04691f526fd9a4f1d
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supersonic/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 42d15192a6b7..077b6584b107 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -24,16 +24,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "supersonic" + lib.optionalString waylandSupport "-wayland";
-  version = "0.21.1";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "dweymouth";
     repo = "supersonic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jKmkj7Y3D2Af7XNOkLY3sknOelvId649NZXpu/fU7ko=";
+    hash = "sha256-Ynw/NLDk2AVmn30llFtt/A9hEheUZ+/VZqXOIdiUSxQ=";
   };
 
-  vendorHash = "sha256-Qg5OWg+iFcGuD8E3/7YwmmciiRGdUFNSHLrEAaqRmnQ=";
+  vendorHash = "sha256-W5Uwma72lqJB+QHkSasi7WArsYlfXLVPph9TlDSxFEk=";
+
+  # "go mod vendor" fails to build; go-gl/glfw fails with an error like:
+  # xdg-shell-client-protocol.h: No such file or directory
+  proxyVendor = true;
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -43,8 +47,8 @@ buildGoModule (finalAttrs: {
     desktopToDarwinBundle
   ];
 
-  # go-glfw doesn't support both X11 and Wayland in single build
-  tags = [ "migrated_fynedo" ] ++ lib.optionals waylandSupport [ "wayland" ];
+  # we could omit the "wayland" and "x11" tags if we wanted to support both X11 and Wayland in single build.
+  tags = [ "migrated_fynedo" ] ++ (if waylandSupport then [ "wayland" ] else [ "x11" ]);
 
   buildInputs = [
     libglvnd
