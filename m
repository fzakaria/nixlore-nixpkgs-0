From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sun, 10 May 2026 00:06:46 +0000
Message-ID: <518449.rc3214070996@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3214070996
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -142,102 +158,114 @@ in
> [...]
> +    # Mirror of upstream qBittorrent's changedDefaults[] table:
> +    # https://github.com/qbittorrent/qBittorrent/blob/master/src/app/upgrade.cpp
> +    # Currently contains only QueueingSystemEnabled. If upstream adds entries,
> +    # this seed needs to be expanded.
> +    # Context: https://github.com/NixOS/nixpkgs/issues/516998
> +    (mkIf (cfg.serverConfig != { }) {
> +      services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled =
> +        mkDefault false;

This is causing the CI failure. `nixfmt` wants a single line. This should have been caught by running `nix fmt` before committing.

```suggestion
      services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled = mkDefault false;
```
