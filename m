From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Fri, 19 Dec 2025 09:11:12 +0000
Message-ID: <471693.rc2634306000@nixpkgs.nixlore.dev>
In-Reply-To: <471693.r3597591238@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.r3597591238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2634306000
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libparse-python/package.nix b/pkgs/by-name/li/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE \
> +      -I${pkgs.yosys}/share/yosys/include \
> +      -I${pkgs.yosys}/share/yosys/include/passes/techmap"
> +  '';
> +

No need to replace yosys this after fetching the submodules (see [comment](https://github.com/NixOS/nixpkgs/pull/471693/changes#r2634303900)).

This said, we still need to patch it to allow for multiple definitions of errors:

```suggestion
  # Mark error methods as weak to allow multiple definitions
  postPatch = ''
    substituteInPlace yosys/passes/techmap/libparse.cc \
        --replace-fail \
          "void LibertyParser::error" \
          "__attribute__((weak)) void LibertyParser::error" \
  '';
```

This is what [upstream is doing](https://github.com/librelane/libparse-python/blob/ff5b26da3d66affb60696fd6c4af7f8726729c8c/default.nix#L20-L22) in their Nix packaging, albeit with `perl`. I think `substituteInPlace` is enough here, though.
