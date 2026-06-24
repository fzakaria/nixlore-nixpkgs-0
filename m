From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: refactor
Date: Wed, 24 Jun 2026 11:34:04 +0000
Message-ID: <534898.rc3466740268@nixpkgs.nixlore.dev>
In-Reply-To: <534898.patch.bf6f5d1300af@nixpkgs.nixlore.dev>
References: <534898@nixpkgs.nixlore.dev> <534898.patch.bf6f5d1300af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534898#discussion_r3466740268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
> @@ -39,13 +50,12 @@ buildGoModule (finalAttrs: {
> [...]
>    postInstall = ''
> +    # so that `bin/crowdsec` is available for `cscli explain` for example
> +    wrapProgram $out/bin/cscli --prefix PATH : $out/bin/
> +
>      mkdir -p $out/share/crowdsec
>      cp -r ./config $out/share/crowdsec/
>  
> -    mkdir -p $out/lib/systemd/system

In the split from module change PR we almost completely redo the systemd service, so copying it is not that helpful.
