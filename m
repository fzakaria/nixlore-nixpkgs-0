From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/56] nixos/fluxer: do not add fluxer.target unconditionally
Date: Wed, 14 Oct 2026 17:11:11 +0000
Message-ID: <574069.patch.4cb6ac50b17e@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/4cb6ac50b17e251bc5c186ddc964100088f2f8bd
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 67dbb903c12c..42930c42d667 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -640,12 +640,12 @@ in
   };
 
   config = {
-    systemd.targets."fluxer" = {
-      enable = cfg.enable;
+    systemd.targets."fluxer" = mkIf cfg.enable {
+      enable = true;
       wantedBy = [ "network-online.target" ];
     };
-    systemd.targets."fluxer-svc" = {
-      enable = cfg.enable;
+    systemd.targets."fluxer-svc" = mkIf cfg.enable {
+      enable = true;
       wantedBy = [ "fluxer.target" ];
     };
 
