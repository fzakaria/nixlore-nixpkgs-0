From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Wed, 10 Dec 2025 00:43:39 +0000
Message-ID: <467398.rc2604808913@nixpkgs.nixlore.dev>
In-Reply-To: <467398.rc2600560669@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.rc2600560669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2604808913
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox/lib.nix b/nixos/modules/programs/firefox/lib.nix
> @@ -0,0 +1,302 @@
> [...]
> +
> +      config = lib.mkIf cfg.enable {
> +        environment.systemPackages = [
> +          (cfg.package.override (old: {
> +            extraPrefsFiles =
> +              (old.extraPrefsFiles or [ ])
> +              ++ cfg.autoConfigFiles
> +              ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];

I still feel like it should be there, with `firefox-autoconfig.js` it's easy to tell at a glance what the file is (e.g. just browsing through /nix/store or a cache) while just `autoconfig.js` could be anything.
