From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add a package option and use it treewide
Date: Tue, 02 Sep 2025 22:26:40 +0000
Message-ID: <427452.rc2317311702@nixpkgs.nixlore.dev>
In-Reply-To: <427452.patch.1aacf9c84a1a@nixpkgs.nixlore.dev>
References: <427452@nixpkgs.nixlore.dev> <427452.patch.1aacf9c84a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427452#discussion_r2317311702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -914,7 +916,7 @@ in
>  
>          security.wrappers.postdrop = {
>            program = "postdrop";
> -          source = "${pkgs.postfix}/bin/postdrop";
> +          source = cfg.package "postdrop";

```suggestion
          source = lib.getExe' cfg.package "postdrop";
```
