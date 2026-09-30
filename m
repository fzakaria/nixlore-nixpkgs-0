From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] but: init at 0.22.3
Date: Wed, 30 Sep 2026 17:37:18 +0000
Message-ID: <559701.rc4147508328@nixpkgs.nixlore.dev>
In-Reply-To: <559701.patch.d1cbcea1d619@nixpkgs.nixlore.dev>
References: <559701@nixpkgs.nixlore.dev> <559701.patch.d1cbcea1d619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559701#discussion_r4147508328
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ];
> +  buildFeatures = [ "packaged-but-distribution" ];
> +
> +  cargoTestFlags = [
> +    "-p"
> +    "but"
> +  ];
> +  checkFlags = lib.concatMap (t: [ "--skip=${t}" ]) [

```suggestion
  checkFlags = lib.map (t: "--skip=${t}") [
```

Or am i missing something?
