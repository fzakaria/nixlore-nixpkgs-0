From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Sat, 10 Jan 2026 10:17:10 +0000
Message-ID: <478196.rc2678526061@nixpkgs.nixlore.dev>
In-Reply-To: <478196.patch.63866146ae7f@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev> <478196.patch.63866146ae7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#discussion_r2678526061
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -6,23 +6,26 @@
> [...]
> +  };
>  
>    config = lib.mkIf config.services.tetrd.enable {
>      environment = {
> -      systemPackages = [ pkgs.tetrd ];
> -      etc."resolv.conf".source = "/etc/tetrd/resolv.conf";
> +      systemPackages = [ config.services.tetrd.package ];
> +      # etc."resolv.conf".source = "/etc/tetrd/resolv.conf";

```suggestion
```
This is very much a nitpick, but I'd probably leave out the comment here (or even better, leave it in and explain why it was removed).
