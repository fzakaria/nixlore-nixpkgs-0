From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Sun, 13 Sep 2026 16:48:45 +0000
Message-ID: <559642.rc4000200637@nixpkgs.nixlore.dev>
In-Reply-To: <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r4000200637
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -13,6 +13,30 @@ let
>    settingsFormat = formats.toml { };
>    configFile = "git-pages.toml";
>    configOutPath = config.configData.${configFile}.path;
> +
> +  hardeningOptions = {
> +    # systemd service hardening

nit: now that this is in a named attrset, the comment feels redundant.
