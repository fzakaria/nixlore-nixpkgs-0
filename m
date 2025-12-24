From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add setting openFirewall
Date: Wed, 24 Dec 2025 16:23:38 +0000
Message-ID: <464984.rc2646004509@nixpkgs.nixlore.dev>
In-Reply-To: <464984.rc2645150966@nixpkgs.nixlore.dev>
References: <464984@nixpkgs.nixlore.dev> <464984.rc2645150966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464984#discussion_r2646004509
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -229,6 +229,14 @@ in
>          '';
>        };
>  
> +      openFirewall = lib.mkOption {

The hard part is offering the flexibility to bind certain services to certain ports.

Maybe something like this, but it has to be a list because of multiple bindings for the same service. If you set nothing (empty list) just don't set the option and it will use the default. So you can just open the default port in that case. 

```nix
{
  bindings = [
    {
      service = "badges";
      address = "*";
      port = 19999;
      ssl = false;
    }
    {
      service = "badges";
      address = "192.168.1.2";
      port = 19999;
      ssl = true;
    } 
    ... 
  ];
}
```
