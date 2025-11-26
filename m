From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Wed, 26 Nov 2025 08:08:09 +0000
Message-ID: <463568.rc2563849471@nixpkgs.nixlore.dev>
In-Reply-To: <463568.rc2549786940@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev> <463568.rc2549786940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568#discussion_r2563849471
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -50,6 +61,7 @@ in
>          '')
>          + cfg.nanorc;
>        systemPackages = [ cfg.package ];
> +      variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkOverride 900 "nano");

as suggested in `#dev:nixos.org` (and i second it myself), `mkDefault` would make it non-breaking
```suggestion
      variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkDefault "nano");
```
