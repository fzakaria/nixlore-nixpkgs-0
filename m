From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display-managers: use absolute PAM module paths
Date: Wed, 20 May 2026 15:15:06 +0000
Message-ID: <520695.r4329802804@nixpkgs.nixlore.dev>
In-Reply-To: <520695@nixpkgs.nixlore.dev>
References: <520695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520695#pullrequestreview-4329802804
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I arrived at the same patch in https://github.com/NixOS/nixpkgs/pull/522263 after debugging #513970. Sadly this PR did not mention that issue, so i didn't see it before opening mine...

Tested the nixos tests with:
```diff
diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
index 2d9303308001..74a3e43a0161 100644
--- a/nixos/tests/ly.nix
+++ b/nixos/tests/ly.nix
@@ -3,6 +3,7 @@
 let
   machineBase = {
     imports = [ ./common/user-account.nix ];
+    security.apparmor.enable = true;
     services.displayManager.ly = {
       enable = true;
       settings = {
diff --git a/nixos/tests/plasma6.nix b/nixos/tests/plasma6.nix
index 330dea78edcf..d535f50a4fdc 100644
--- a/nixos/tests/plasma6.nix
+++ b/nixos/tests/plasma6.nix
@@ -13,6 +13,7 @@
       imports = [ ./common/user-account.nix ];
       services.xserver.enable = true;
       services.displayManager.plasma-login-manager.enable = true;
+      security.apparmor.enable = true;
       # FIXME: this should be testing Wayland
       services.displayManager.defaultSession = "plasmax11";
       services.desktopManager.plasma6.enable = true;
```

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
