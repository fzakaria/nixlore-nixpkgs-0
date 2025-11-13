From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tor: use `cfg.package` instead of `pkgs.tor`
Date: Thu, 13 Nov 2025 22:11:05 +0000
Message-ID: <461383.patch.ed28b0b09aa5@nixpkgs.nixlore.dev>
In-Reply-To: <461383@nixpkgs.nixlore.dev>
References: <461383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461383/commits/ed28b0b09aa5968248c0f8e2517fb6811877a9fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1c350a14206745b183e6c29daf1171a587ee165)
---
 nixos/modules/services/security/tor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 6b69bb684d78..155f71870432 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1326,7 +1326,7 @@ in
     systemd.services.tor = {
       description = "Tor Daemon";
       documentation = [ "man:tor(8)" ];
-      path = [ pkgs.tor ];
+      path = [ cfg.package ];
 
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
