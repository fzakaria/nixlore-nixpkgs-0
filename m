From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use systemd cache directory
Date: Sat, 10 Jan 2026 18:36:19 +0000
Message-ID: <474615.rc2678883406@nixpkgs.nixlore.dev>
In-Reply-To: <474615.patch.1b689fe57e80@nixpkgs.nixlore.dev>
References: <474615@nixpkgs.nixlore.dev> <474615.patch.1b689fe57e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474615#discussion_r2678883406
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -873,7 +873,9 @@ in
>            options.BridgeRelay = optionBool "BridgeRelay" // {
>              default = false;
>            };
> -          options.CacheDirectory = optionPath "CacheDirectory";
> +          options.CacheDirectory = optionPath "CacheDirectory" // {
> +            default = "/var/cache/tor";

This changes [upstream's defaults](https://2019.www.torproject.org/docs/tor-manual.html.en#CacheDirectory:~:text=(Default%3A%20uses%20the%20value%20of%20DataDirectory.)) since if no value is provided it falls back to [`services.tor.settings.DataDirectory`](https://search.nixos.org/options?channel=unstable&show=services.tor.settings.DataDirectory) (currently: `/var/lib/tor`).

I am unaware of specific rules, but afaik nixpkgs tries to keep software as aligned with upstream as possible so it might be worth considering. 🤔
