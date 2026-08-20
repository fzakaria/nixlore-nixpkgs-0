From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Thu, 20 Aug 2026 16:30:54 +0000
Message-ID: <554009.rc3823449478@nixpkgs.nixlore.dev>
In-Reply-To: <554009.rc3816992323@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.rc3816992323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r3823449478
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,62 @@
> [...]
> +      environment.systemPackages = lib.mkIf cfg.enable (
> +        [
> +          cfg.package
> +        ]
> +        ++ cfg.plugins
> +      );
> +
> +      environment.variables = lib.mkIf (cfg.enable && cfg.plugins != [ ]) {

> Also, would the root of this symlinkJoin be the right target for this variable? Wouldn't it need to point to a subfolder?

Currently, we do not have a standard for the file structure a vlc plugin derivation needs to follow. The only plugin I in nixpkgs I know of `vlc-bittorrent` has everything in the root, and that is the default logic upstream uses for installation.

Also, it works. So, currently, the answer is yes, unless we also change the plugin derivations to have the plugin files in, say `/vlc/plugins/` instead of `/`.
