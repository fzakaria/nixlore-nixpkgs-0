From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Sun, 12 Oct 2025 01:23:57 +0000
Message-ID: <445120.rc2423254820@nixpkgs.nixlore.dev>
In-Reply-To: <445120.patch.429035971208@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.patch.429035971208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2423254820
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

One thing we lose because of the binary wrapper is that before these changes it was possible to use Nix to install Idris2 and then carry on using Idris2 to manage its own additional libraries and whatnot because the wrapper set the `IDRIS2_PREFIX` to the default Idris2 install location (outside of Nix). The upshot of that was that you could use your Idris2 install to build non-nix projects easily even if those projects built using the "old school" process of `idris2 --install`ing its dependencies before building itself.

Is that a big loss? I'm not sure it is, but it's a breaking change at least. I'd call it a bit of a bummer personally but binary wrappers are quite nice in most respects.
