From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/journald: move enableHttpGateway rename to journald-gateway.nix
Date: Tue, 07 Apr 2026 17:27:06 +0000
Message-ID: <507667.patch.9c32386c278f@nixpkgs.nixlore.dev>
In-Reply-To: <507667@nixpkgs.nixlore.dev>
References: <507667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507667/commits/9c32386c278f4d0028caf839506892780400014f
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

journald.nix had mkRenamedOptionModule from enableHttpGateway to
services.journald.gateway.enable. Move it to journald-gateway.nix
where the target option is defined.
---
 nixos/modules/system/boot/systemd/journald-gateway.nix | 7 +++++++
 nixos/modules/system/boot/systemd/journald.nix         | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald-gateway.nix b/nixos/modules/system/boot/systemd/journald-gateway.nix
index b8c0a1a25d6d..cede0a65f510 100644
--- a/nixos/modules/system/boot/systemd/journald-gateway.nix
+++ b/nixos/modules/system/boot/systemd/journald-gateway.nix
@@ -21,6 +21,13 @@ let
   };
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "journald" "enableHttpGateway" ]
+      [ "services" "journald" "gateway" "enable" ]
+    )
+  ];
+
   meta.maintainers = [ lib.maintainers.raitobezarius ];
   options.services.journald.gateway = {
     enable = lib.mkEnableOption "the HTTP gateway to the journal";
diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 279da8f47c0b..7596228b75ff 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -10,10 +10,6 @@ let
 in
 {
   imports = [
-    (lib.mkRenamedOptionModule
-      [ "services" "journald" "enableHttpGateway" ]
-      [ "services" "journald" "gateway" "enable" ]
-    )
   ];
 
   options = {
