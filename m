From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: lib usage improvements - prefer more specialized functions over folds
Date: Sun, 18 Jan 2026 13:12:06 +0000
Message-ID: <455792.rc2702403056@nixpkgs.nixlore.dev>
In-Reply-To: <455792.patch.65a665a9f0b5@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev> <455792.patch.65a665a9f0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792#discussion_r2702403056
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/wrapper.nix b/pkgs/applications/networking/irc/weechat/wrapper.nix
> @@ -86,9 +86,7 @@ let
>  
>            mkScript = drv: lib.forEach drv.scripts (script: "/script load ${drv}/share/${script}");
>  
> -          scripts = builtins.concatStringsSep ";" (
> -            lib.foldl (scripts: drv: scripts ++ mkScript drv) [ ] (config.scripts or [ ])
> -          );
> +          scripts = lib.concatMapStringsSep ";" mkScript (config.scripts or [ ]);

On first sight it doesn't look correct: previously `mkScript` was applied to each item in `config.scripts` list, and now it is applied to the whole list?

This code looks already broken/unnecessary, because In this context `config` refers to a variable in the let binding above (rather than the nixpkgs config), which is an attrset with only `plugins` name, therefore `config.scripts` can never exist.
