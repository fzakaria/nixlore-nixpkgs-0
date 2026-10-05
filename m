From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 05 Oct 2026 10:48:45 +0000
Message-ID: <569784.rc4183148149@nixpkgs.nixlore.dev>
In-Reply-To: <569784.r5413314786@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.r5413314786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4183148149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/headroom-ai/default.nix b/pkgs/development/python-modules/headroom-ai/default.nix
> @@ -0,0 +1,326 @@
> [...]
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  # The upstream [all] extra covers every supported runtime feature.
> +  inherit dependencies;
> +
> +  makeWrapperArgs = [
> +    # Proxy startup re-execs `python -m headroom.cli`; preserve its package closure for that child interpreter.

Would it make sense to patch that re-exec out?

```suggestion
    # Proxy startup re-execs `python -m headroom.cli`; preserve the PYTHONPATH
```
