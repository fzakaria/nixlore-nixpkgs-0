From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2-as-ninja: init
Date: Mon, 15 Dec 2025 16:05:10 +0000
Message-ID: <448640.rc2620005038@nixpkgs.nixlore.dev>
In-Reply-To: <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
References: <448640@nixpkgs.nixlore.dev> <448640.patch.a9255da9404e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448640#discussion_r2620005038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n2/n2-as-ninja/package.nix b/pkgs/by-name/n2/n2-as-ninja/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      # The code that produces the wrapper is in the Nixpkgs repo, and the
> +      # Nixpkgs repo is MIT Licensed.
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ sandarukasa ];
> +    };
> +  }
> +  ''
> +    mkdir -p $out/bin/ && ln -s ${n2}/bin/${n2.meta.mainProgram} $out/bin/${mainProgram}

```suggestion
    mkdir -p $out/bin
    ln -s ${lib.getExe n2} $out/bin/${mainProgram}
```
