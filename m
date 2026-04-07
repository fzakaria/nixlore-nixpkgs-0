From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:32:41 +0000
Message-ID: <501051.rc3048218922@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037090959@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037090959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048218922
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,133 @@
> [...]
> +in
> +{
> +  options.services.yamtrack = {
> +    enable = lib.mkEnableOption "Yamtrack";
> +    package = lib.mkPackageOption pkgs "yamtrack" { };
> +
> +    virtualHost = mkOption {
> +      type = types.nullOr types.str;

I also saw this in other services like tt-rss or rss-bridge so thought it's a good and common approach. If this is unacceptable, how about having a webserver toggle similar to [what rss-bridge has](https://search.nixos.org/options?channel=25.11&query=services.rss-bridge&show=services.rss-bridge.webserver)? This would be forwards-compatible with possibly adding more reverse proxies as options in the future.
