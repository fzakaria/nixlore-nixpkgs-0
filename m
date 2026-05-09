From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sat, 09 May 2026 19:27:29 +0000
Message-ID: <518449.rc3213777615@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3213777615
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix

The nesting is what's causing the `treefmt` CI failure. You should make sure to run `nix fmt` before submitting code. But more importantly, that would create a giant diff. It would be much cleaner to pull the `cfg.enable` gate to the top like so:
 ```nix
  config = mkIf cfg.enable (mkMerge [
    (mkIf (cfg.serverConfig != { }) {
      services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled =
        mkDefault false;
    })
    {
      systemd = { ... };           # unchanged from current main
      networking.firewall.allowedTCPPorts = ...;  # unchanged from current main
    }
  ])
```
This way the diff only shows the seed addition and a single `mkMerge` wrapper. No spurious indentation changes, no "end `mkIf`"/"end `mkMerge`" comments needed, and linting passes cleanly.
