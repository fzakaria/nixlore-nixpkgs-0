From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:15:10 +0000
Message-ID: <560431.rc4294537491@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294537491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -130,41 +152,44 @@ in
> [...]
> +      description = "Moonshine game streaming server";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      requires = [ "user@${toString cfg.uid}.service" ];
> +      after = [
> +        "network.target"
> +        "user@${toString cfg.uid}.service"
> +      ];

```suggestion
      after = [
        "network.target"
      ];
```
