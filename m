From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: don't block multi-user.target on autoconnect
Date: Wed, 23 Sep 2026 11:25:53 +0000
Message-ID: <566155.patch.72c5bfd80ef4@nixpkgs.nixlore.dev>
In-Reply-To: <566155@nixpkgs.nixlore.dev>
References: <566155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566155/commits/72c5bfd80ef45f7a6596bb677cd884785a5fabb2
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tailscaled-autoconnect only becomes ready once connected, so being
wanted by multi-user.target stalls offline boots until it times out.
Pull it and tailscaled-set in from tailscaled.service instead.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/services/networking/tailscale.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0d3e5ae78429..86f7dbe62e99 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -183,7 +183,7 @@ in
     systemd.services.tailscaled-autoconnect = mkIf (cfg.authKeyFile != null) {
       after = [ "tailscaled.service" ];
       wants = [ "tailscaled.service" ];
-      wantedBy = [ "multi-user.target" ];
+      wantedBy = [ "tailscaled.service" ];
       serviceConfig = {
         Type = "notify";
       };
@@ -240,7 +240,7 @@ in
         "tailscaled-autoconnect.service"
       ];
       wants = [ "tailscaled.service" ];
-      wantedBy = [ "multi-user.target" ];
+      wantedBy = [ "tailscaled.service" ];
       serviceConfig = {
         Type = "oneshot";
       };
