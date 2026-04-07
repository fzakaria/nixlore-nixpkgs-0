From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/48] nixos/ssh: use 'or false' for openssh and xserver reads
Date: Tue, 07 Apr 2026 21:43:21 +0000
Message-ID: <507740.patch.89d6676a05b7@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/89d6676a05b757a5c56b2042e4983a292273c6c0
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssh.nix reads services.openssh.settings.X11Forwarding and
services.xserver.enable for setXAuthLocation/enableAskPassword defaults.
---
 nixos/modules/programs/ssh.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index f883abb2b62c..1fd630805999 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -45,7 +45,7 @@ in
 
       enableAskPassword = lib.mkOption {
         type = lib.types.bool;
-        default = config.services.xserver.enable;
+        default = config.services.xserver.enable or false;
         defaultText = lib.literalExpression "config.services.xserver.enable";
         description = "Whether to configure SSH_ASKPASS in the environment.";
       };
@@ -315,9 +315,9 @@ in
   config = {
 
     programs.ssh.setXAuthLocation = lib.mkDefault (
-      config.services.xserver.enable
+      (config.services.xserver.enable or false)
       || config.programs.ssh.forwardX11 == true
-      || config.services.openssh.settings.X11Forwarding
+      || (config.services.openssh.settings.X11Forwarding or false)
     );
 
     assertions = [
