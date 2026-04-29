From: "Marco Ceresa" <bluemonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent: clarify profileDir option documentation
Date: Wed, 29 Apr 2026 20:07:51 +0000
Message-ID: <514837.patch.2e7933762974@nixpkgs.nixlore.dev>
In-Reply-To: <514837@nixpkgs.nixlore.dev>
References: <514837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514837/commits/2e7933762974d30a05f79c851ec37ac4294d6c9e
X-GitHub-Login: bluemonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qbittorrent.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 57b2d36b25fe..14ecbcf2d807 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -76,7 +76,12 @@ in
     profileDir = mkOption {
       type = path;
       default = "/var/lib/qBittorrent";
-      description = "the path passed to qbittorrent via --profile.";
+      description = ''
+        The path passed to qbittorrent via --profile.
+        Please note that the resulting systemd service will be run with some very strict security controls,
+        such as `ProtectHome=yes`, `PrivateUsers=true`, and `ProtectSystem=full` among others, so you cannot specify
+        a profileDir in your home directory. See [this bug report](https://github.com/NixOS/nixpkgs/issues/514206) for further info.
+      '';
     };
 
     openFirewall = mkEnableOption "opening both the webuiPort and torrentPort over TCP in the firewall";
