From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Fri, 17 Oct 2025 17:06:57 +0000
Message-ID: <445120.rc2440634906@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2423254820@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2423254820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2440634906
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/wrapped.nix b/pkgs/by-name/id/idris2/wrapped.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "idris2-wrapped";
> +
> +  paths = [ idris2-unwrapped ] ++ extraPackages;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/idris2" \

>  I think I am sold on the prefix being where Idris2 actually lives within the store by default.

Could add to the wrapper `--set-default IDRIS2_PREFIX "$out"` so that it is only set if nothing else is set in the user's environment
