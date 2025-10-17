From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Fri, 17 Oct 2025 16:14:06 +0000
Message-ID: <445120.rc2440511250@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2423254820@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2423254820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2440511250
X-GitHub-Login: mattpolzin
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

I think that's a nice suggestion, to set the prefix and/or additional `IDRIS2_PACKAGE_PATH` entries in user configs if a less nixy Idris2 install is desired (installed via Nix but capable of operating on Idris2 projects that aren't nix-aware without additional work).

Do you mind adding a note about how to get this working to the nixpkgs Idris2 section of the documentation? I think alluding to the fact that `idris2 --install` is going to fail out of box would also be nice in that same vein.

Given a note on that in the documentation, I think I am sold on the prefix being where Idris2 actually lives within the store by default.
