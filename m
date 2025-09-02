From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Tue, 02 Sep 2025 13:15:26 +0000
Message-ID: <438978.rc2316063928@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc2314584530@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc2314584530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2316063928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  stdenv,
> +  xorg,
> +  build ? "103187",
> +  libraries ? [ ],
> +  platform ? "linux-x86-64",
> +  version ? "19.05",

> * i cannot use `stdenv.hostPlatform.system`, it would output `x86_64-linux`, and eiffelstudio wants `linux-x86-64`, the naming convention is different.

You want something like this:
```nix
mapArch = {
  "x86_64-linux" = "linux-x86-64";
}.${stdenv.hostPlatform.system} or (throw "eifel-studio does not support architecture ${stdenv.hostPlatform.system}");
```

> also, if i want to use version in the fetch url, should i use let ... in + inherit or rec? Right now I've use the former, im waiting for confirmation before pushing

both are fine, there is also the newer finalAttrs pattern. I usually use rec or finalAttrs myself.
