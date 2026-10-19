From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memgraph: init at 3.14.0
Date: Mon, 19 Oct 2026 22:15:36 +0000
Message-ID: <548777.rc4319425595@nixpkgs.nixlore.dev>
In-Reply-To: <548777.patch.b321231e0d0e@nixpkgs.nixlore.dev>
References: <548777@nixpkgs.nixlore.dev> <548777.patch.b321231e0d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548777#discussion_r4319425595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memgraph/package.nix b/pkgs/by-name/me/memgraph/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  version = "3.13.2";
> +  src = fetchurl {
> +    url = "https://download.memgraph.com/memgraph/v${finalAttrs.version}/${
> +      {
> +        "x86_64-linux" = "x86_64";
> +        "aarch64-linux" = "aarch64";
> +      }
> +      .${stdenv.hostPlatform.system}

```suggestion
      .${stdenv.hostPlatform.system} or throw "Unsupported system: ${stdenv.hostPlatform.system}"
```
Otherwise other platforms fail with a syntax error
