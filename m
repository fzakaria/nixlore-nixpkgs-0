From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sat, 21 Mar 2026 12:37:58 +0000
Message-ID: <500850.rc2969539193@nixpkgs.nixlore.dev>
In-Reply-To: <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r2969539193
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -40,10 +41,14 @@
> [...]
> +  ibtool,
> +  actool,
> +  coreutils,
>  }:
>  
>  let
> -  inherit (lib) cmakeBool optionals;
> +  inherit (lib) cmakeBool optional optionals optionalString;

```suggestion
  inherit (lib) cmakeBool optionals optionalString;
```
`lib.optional` is probably the most misused function in nixpkgs. Let's just not use it at all.
