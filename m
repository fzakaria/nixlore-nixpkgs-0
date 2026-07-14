From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use systemd cache directory
Date: Tue, 14 Jul 2026 16:11:22 +0000
Message-ID: <474615.rc3580696543@nixpkgs.nixlore.dev>
In-Reply-To: <474615.rc2678883406@nixpkgs.nixlore.dev>
References: <474615@nixpkgs.nixlore.dev> <474615.rc2678883406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474615#discussion_r3580696543
X-GitHub-Login: AndrewKvalheim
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

I think that makes sense for settings that affect the behavior of the application, but wiring up system resources like this feels within scope of the distribution.
