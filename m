From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 21:02:25 +0000
Message-ID: <513438.rc3142564682@nixpkgs.nixlore.dev>
In-Reply-To: <513438.rc3142490861@nixpkgs.nixlore.dev>
References: <513438@nixpkgs.nixlore.dev> <513438.rc3142490861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513438#discussion_r3142564682
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedpl/package.nix b/pkgs/by-name/on/onedpl/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    onetbb
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "ONEDPL_BACKEND" "dpcpp")
> +  ];
> +
> +  doCheck = false;

From my own testing; 
```nix
  doCheck = true;
  checkTarget = "build-onedpl-tests";
```
takes the build time from under a minute to, on my machine, around 2-3 hours.

I'd say that's a bit excessive for nix packaging to build every time.
Also, they're mainly for the GPU, so not too useful in the sandbox.

```suggestion
  # Build times for the tests are excessive
  # and to be truly meaningful, they'd require a GPU
  doCheck = false;
```
