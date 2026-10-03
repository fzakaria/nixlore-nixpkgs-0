From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:47:00 +0000
Message-ID: <564752.rc4175236156@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175236156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -74,22 +121,35 @@ buildGoModule (finalAttrs: {
>    ldflags = [
>      "-X main.Environment=prod"
>      "-X main.Version=${finalAttrs.version}"
> +    # matches upstream's own documented default (.env.sample); without it,
> +    # remote-config downloads (which gate meshnet/libtelio/nordwhisper
> +    # feature flags) resolve to the wrong CDN path and silently 404.

```suggestion
    # matches upstream's default from .env.sample
```
