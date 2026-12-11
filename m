From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Fri, 11 Dec 2026 08:47:42 +0000
Message-ID: <600199.rc4885339345@nixpkgs.nixlore.dev>
In-Reply-To: <600199.rc4874965175@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.rc4874965175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4885339345
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

Tell you what, let me break it down for you again. This might be your first time encountering Nix, after all. So:
`buildInputs` and `dependencies` are both array elements. They take an array—written as `[ arg1 arg2 arg3 ]`—as their value. The expression `buildInputs = buildInputs ++ dependencies` simply means that two arrays are being joined together. In other words:
```nix
[1 2 3] ++ [4 5 6]
=> [ 1 2 3 4 5 6 ]
```
Just a quick side note: you still have `build-inputs` defined, and it contains dependencies that also appear in `dependencies`. While this won’t break your package—since a package cannot be installed twice in the same environment—it’s not exactly clean. I’d like to ask—and this will be the last thing, I promise—that you remove the `build-inputs` from your code. If, contrary to expectations, this leads to any errors, feel free to call me out on it and revert the changes.
