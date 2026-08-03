From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 08:18:01 +0000
Message-ID: <546633.rc3702331271@nixpkgs.nixlore.dev>
In-Reply-To: <546633.rc3702175129@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.rc3702175129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702331271
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # FIX:
> +    # > ERROR Unmet dependencies (checked against /nix/store/XXX-python3-3.14.6/bin/python3.14):
> +    # >       cuda-toolkit[cudart,nvcc]<14,>=13.1
> +    # >             wanted: <14,>=13.1
> +    # >              found: not installed

Personally, I prefer it be inside `postPatch`. If one were to examine the attribute, they'd see why we're doing the change, as opposed to it being "lost" as a Nix comment.
```nix
nix-repl> :p python3Packages.nvmath-python.postPatch
# FIX:
# > ERROR Unmet dependencies (checked against /nix/store/XXX-python3-3.14.6/bin/python3.14):
# >       cuda-toolkit[cudart,nvcc]<14,>=13.1
# >             wanted: <14,>=13.1
# >              found: not installed
sed -i '/cuda-toolkit/d' pyproject.toml
```
