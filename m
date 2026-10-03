From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:46:27 +0000
Message-ID: <564752.rc4175233999@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175233999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -51,13 +56,55 @@ buildGoModule (finalAttrs: {
> [...]
> +  # `moose` and `quench` are the remaining tags and are proprietary/internal
> +  # only -- deliberately left out.
> +  #
> +  # cdnrc gates the *real* remote-config client (config/remote.CdnRemoteConfig).
> +  # Without it, cmd/daemon/no_cdnrc_cfg.go substitutes a stub whose
> +  # IsFeatureEnabled unconditionally returns false -- which silently disables
> +  # meshnet (and any other remote-config-gated feature) even though telio/drop
> +  # are otherwise fully linked in.

```suggestion.
  # `moose` and `quench` are the remaining tags and are proprietary/internal only
```
