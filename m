From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Tue, 09 Jun 2026 08:25:53 +0000
Message-ID: <527886.rc3379024466@nixpkgs.nixlore.dev>
In-Reply-To: <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3379024466
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +    # build and package everything into dist/
> +    node scripts/pm.cjs vite build
> +
> +    runHook postBuild
> +  '';
> +
> +  checkPhase = ''

Else the checks won't run

```suggestion
  doCheck = true;

  checkPhase = ''
```
