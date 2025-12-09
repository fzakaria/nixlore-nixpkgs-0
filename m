From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Tue, 09 Dec 2025 08:31:35 +0000
Message-ID: <467398.rc2601597848@nixpkgs.nixlore.dev>
In-Reply-To: <467398.rc2600560669@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.rc2600560669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2601597848
X-GitHub-Login: mBornand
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

We actually do not need the branded name here, so I removed it.
