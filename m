From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] various: migrate packages to by-name
Date: Mon, 18 May 2026 00:11:15 +0000
Message-ID: <514031.rc3255717641@nixpkgs.nixlore.dev>
In-Reply-To: <514031.patch.7d6386fbe94f@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev> <514031.patch.7d6386fbe94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031#discussion_r3255717641
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cplex/package.nix b/pkgs/by-name/cp/cplex/package.nix
> @@ -17,9 +17,12 @@
> [...]
>    glibcLocales,
> -  releasePath ? null,
> +  config,
>  }:
>  
> +let
> +  releasePath = config.cplex.releasePath or null;
> +in

```suggestion
  config,
  releasePath ? config.cplex.releasePath or null,
}:
```

it's nice to preserve the non-`config` route of customizing packages
