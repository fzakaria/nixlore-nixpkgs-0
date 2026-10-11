From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mympd: set ca_cert_store to the NixOS CA bundle
Date: Sun, 11 Oct 2026 16:52:21 +0000
Message-ID: <572884.patch.4995789de8a2@nixpkgs.nixlore.dev>
In-Reply-To: <572884@nixpkgs.nixlore.dev>
References: <572884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572884/commits/4995789de8a2fc5edccf2aa8779882cc4047c74f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

myMPD refuses to start without a CA cert store, and its lookup uses
lstat(), which rejects the symlinks under /etc/ssl/certs.

Assisted-by: Claude Code:claude-sonnet-5-5
---
 nixos/modules/services/audio/mympd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
index 5f0b027d33bf..36268cc6b53c 100644
--- a/nixos/modules/services/audio/mympd.nix
+++ b/nixos/modules/services/audio/mympd.nix
@@ -81,6 +81,10 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    # Upstream looks for the CA store using lstat(), which doesn't accept the
+    # symlinks NixOS uses under /etc/ssl/certs.
+    services.mympd.settings.ca_cert_store = lib.mkDefault config.security.pki.caBundle;
+
     systemd.services.mympd = {
       # upstream service config: https://github.com/jcorporation/myMPD/blob/master/contrib/initscripts/mympd.service.in
       after = [ "mpd.service" ];
