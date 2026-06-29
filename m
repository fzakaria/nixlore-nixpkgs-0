From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntfy-sh: add RuntimeDirectory to systemd unit
Date: Mon, 29 Jun 2026 04:40:27 +0000
Message-ID: <536534.patch.48d7cf98bd29@nixpkgs.nixlore.dev>
In-Reply-To: <536534@nixpkgs.nixlore.dev>
References: <536534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536534/commits/48d7cf98bd299f112bdd6fae0025bf4ec14a33cc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is useful for the listen-unix option, since it creates a unix socket and sockets go into the runtime directory
---
 nixos/modules/services/misc/ntfy-sh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 8e10576f54e4..69919c83e779 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -103,6 +103,7 @@ in
           ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
           User = cfg.user;
           StateDirectory = "ntfy-sh";
+          RuntimeDirectory = "ntfy-sh";
 
           DynamicUser = true;
           AmbientCapabilities = "CAP_NET_BIND_SERVICE";
