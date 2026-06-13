From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frp: 0.66.0 -> 0.69.1
Date: Sat, 13 Jun 2026 19:42:59 +0000
Message-ID: <516105.rc3408509249@nixpkgs.nixlore.dev>
In-Reply-To: <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
References: <516105@nixpkgs.nixlore.dev> <516105.patch.d8123742614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516105#discussion_r3408509249
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
> @@ -1,22 +1,26 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "fatedier";
>      repo = "frp";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-GFvXdhX7kA43kppWWdL7KhummUCqpa1cQ7V2d9ISGfo=";
> +    tag = "v${version}";
> +    hash = "sha256-AF0SrJFqWzwYJZSRm36fl+nR3TO6GldUMko18AkhjLI=";
>    };

There is no need to factor this out into a let block.

You can just import `frp` at the top and just

```
  web = callPackage ./dashboard.nix { inherit (frp) version src; };
```
