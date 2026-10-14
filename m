From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Wed, 14 Oct 2026 22:17:12 +0000
Message-ID: <568832.rc4276867461@nixpkgs.nixlore.dev>
In-Reply-To: <568832.patch.9f441ab6fe99@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev> <568832.patch.9f441ab6fe99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#discussion_r4276867461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/litellm.nix b/nixos/tests/litellm.nix
> @@ -21,7 +22,5 @@ in
>      machine.wait_for_open_port(${mainPort})
>    '';
>  
> -  meta = {
> -    maintainers = [ ];
> -  };
> +  meta.maintainers = pkgs.litellm.meta.maintainers;

```suggestion
  meta = {
    inherit (pkgs.litellm.meta) maintainers;
  };
```
