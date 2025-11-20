From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Thu, 20 Nov 2025 09:03:52 +0000
Message-ID: <445206.rc2544977487@nixpkgs.nixlore.dev>
In-Reply-To: <445206.patch.d833743df4ff@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev> <445206.patch.d833743df4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206#discussion_r2544977487
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/raven/default.nix b/pkgs/development/ocaml-modules/raven/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  # remove docs to prevent pulling unnecessary dependencies during check phase
> +  postUnpack = ''
> +    rm -r $sourceRoot/{book,www}
> +  '';
> +
> +  propagatedBuildInputs = [

This *feels* like we have circular dependencies since all the `raven-*` packages are using `src`, `version` and `postUnpack` from this package.

I'm not sure if this is a OK pattern, I'll defer to @vbgl
