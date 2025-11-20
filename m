From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/orca: Don't pull in from `graphical-session.target`
Date: Thu, 20 Nov 2025 04:47:52 +0000
Message-ID: <463373.patch.236b223cf88e@nixpkgs.nixlore.dev>
In-Reply-To: <463373@nixpkgs.nixlore.dev>
References: <463373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463373/commits/236b223cf88e0334b78b41ddfe83c5a9d5df49c6
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enabled the screen reader by default in non-GNOME sessions.

Fixes #462935
---
 nixos/modules/services/accessibility/orca.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index 5c7d31ffcd05..43f7f6e89378 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -21,7 +21,6 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
-    systemd.user.services.orca.wantedBy = [ "graphical-session.target" ];
     services.gnome.at-spi2-core.enable = true;
     services.speechd.enable = true;
   };
