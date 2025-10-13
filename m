From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 13 Oct 2025 20:32:51 +0000
Message-ID: <445120.rc2427280473@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2423254820@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2423254820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2427280473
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

Yeah, I get it. I generally prefer to keep global path entries outside of Nixpkgs. If someone really want it you can:

1. Set it in your environment (i.e. `home.sessionVariables.IDRIS2_PREFIX = home.homeDirectory + "/.idris2"`)
2. Set it in your dev shell

If it is really desired could add a shellHook, though I'd prefer to do that in a follow-up PR.
