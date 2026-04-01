From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wivrn: Fix module option being removed without new error
Date: Wed, 01 Apr 2026 18:09:12 +0000
Message-ID: <505760.patch.5b8c4fc50997@nixpkgs.nixlore.dev>
In-Reply-To: <505760@nixpkgs.nixlore.dev>
References: <505760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505760/commits/5b8c4fc50997ab47e5dbd60fb6d8589fd3d50d29
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/wivrn.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 522a2dc174ea..0515d93d71cb 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -72,6 +72,11 @@ let
   );
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "wivrn" "defaultRuntime" ] ''
+      WiVRn now manages the active runtime itself, so this option has been removed.
+    '')
+  ];
   options = {
     services.wivrn = {
       enable = mkEnableOption "WiVRn, an OpenXR streaming application";
