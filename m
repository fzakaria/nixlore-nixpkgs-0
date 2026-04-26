From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: Enable by default
Date: Sun, 26 Apr 2026 16:53:48 +0000
Message-ID: <512584.rc3143817549@nixpkgs.nixlore.dev>
In-Reply-To: <512584.patch.b403014e4f87@nixpkgs.nixlore.dev>
References: <512584@nixpkgs.nixlore.dev> <512584.patch.b403014e4f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512584#discussion_r3143817549
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -369,6 +356,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>  - `systemd.network.*` has been updated to support all configuration options from upstream `networkd` version 259.
> 
> +- `networking.resolvconf.enable` is no longer predicated on the existence of `environment.etc."resolv.conf"`, and instead is set to false explicitly when systemd-resolved is in use.
> +

I'd make it clearer what this means concretely, something like this:

```suggestion
- `networking.resolvconf.enable` now defaults to `true` unconditionally instead of `!(config.environment.etc ? "resolv.conf")`.If you set `environment.etc."resolv.conf"` yourself, then you should also set `networking.resolvconf.enable = false`.
```
