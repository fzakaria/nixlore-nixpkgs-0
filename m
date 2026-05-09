From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sat, 09 May 2026 19:03:38 +0000
Message-ID: <518449.rc3213739129@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3213739129
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -142,7 +158,19 @@ in
> [...]
> -  config = mkIf cfg.enable {
> +  config = mkMerge [
> +    # When using declarative serverConfig, pre-seed the setting that qBittorrent
> +    # changed its upstream default for. Without this, qBittorrent detects a
> +    # non-empty on-disk config on first start and activates "legacy mode",
> +    # which silently applies old defaults (e.g. QueueingSystemEnabled=true)
> +    # regardless of the current upstream default (false).
> +    # See: https://github.com/NixOS/nixpkgs/issues/516998

The maintenance concern @undefined-landmark raised in the issue was about mirroring upstream's `changedDefaults[]` table. Linking to the NixOS issue doesn't help future maintainers know what to monitor. Replace with a pointer to the upstream file:
```suggestion
    # Mirror of upstream qBittorrent's changedDefaults[] table:
    # https://github.com/qbittorrent/qBittorrent/blob/master/src/app/upgrade.cpp
    # Currently contains only QueueingSystemEnabled. If upstream adds entries, this seed needs to be expanded.
    # Context: https://github.com/NixOS/nixpkgs/issues/516998
```
