From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/56] nixos/fluxer: fluxer.target: wantedBy multi-user.target, after network-online.target
Date: Wed, 14 Oct 2026 17:11:12 +0000
Message-ID: <574069.patch.d3ec62a8f021@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/d3ec62a8f02151dc69c22d70475dd4108cd35196
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/fluxer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 42930c42d667..4c3fc57da724 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -642,7 +642,9 @@ in
   config = {
     systemd.targets."fluxer" = mkIf cfg.enable {
       enable = true;
-      wantedBy = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
     };
     systemd.targets."fluxer-svc" = mkIf cfg.enable {
       enable = true;
